/**
 * Tab Context - Manages browser-style tabs for the POS application
 * Features:
 * - Multiple tabs with unique IDs
 * - POS tab always open (not closeable)
 * - Persistence to localStorage
 * - Each tab maintains its own path
 */

import React, { createContext, useContext, useState, useEffect, ReactNode } from 'react';
import {
    ShoppingCart,
    Users,
    FileText,
    Package,
    FolderOpen,
    TrendingUp,
    DollarSign,
    CreditCard,
    Calendar,
    Clock,
    Ruler,
    Settings,
    Shield,
    UserCheck,
    Printer,
    MessageSquare,
    Send,
    RotateCcw,
    Truck,
    Building2,
    Receipt,
} from 'lucide-react';

export interface Tab {
    id: string;
    path: string;
    title: string;
    iconName: string; // Store icon name instead of component
    closeable: boolean;
}

interface TabContextType {
    tabs: Tab[];
    activeTabId: string;
    refreshCounter: number;
    addTab: (path: string) => void;
    closeTab: (id: string) => void;
    setActiveTab: (id: string) => void;
    navigateInCurrentTab: (path: string) => void;
    refreshActiveTab: () => void;
}

const TabContext = createContext<TabContextType | undefined>(undefined);

// Mapping of paths to tab info
export const pathToTabInfo: Record<string, { title: string; iconName: string }> = {
    '/': { title: 'نقطة البيع', iconName: 'ShoppingCart' },
    '/customers': { title: 'العملاء', iconName: 'Users' },
    '/invoices': { title: 'الفواتير', iconName: 'FileText' },
    '/inventory': { title: 'المخزون', iconName: 'Package' },
    '/warehouses': { title: 'المخازن', iconName: 'Building2' },
    '/product-categories': { title: 'التصنيفات', iconName: 'FolderOpen' },
    '/suppliers': { title: 'الموردين', iconName: 'Truck' },
    '/purchases': { title: 'المشتريات', iconName: 'Package' },
    '/purchase-returns': { title: 'مرتجع المشتريات', iconName: 'RotateCcw' },
    '/sales-returns': { title: 'مرتجع المبيعات', iconName: 'RotateCcw' },
    '/employees': { title: 'الموظفين', iconName: 'UserCheck' },
    '/employee-advances': { title: 'السلف', iconName: 'DollarSign' },
    '/employee-deductions': { title: 'الخصومات', iconName: 'DollarSign' },
    '/expenses': { title: 'المصروفات', iconName: 'TrendingUp' },
    '/expense-categories': { title: 'تصنيفات المصروفات', iconName: 'FolderOpen' },
    '/deposits': { title: 'الإيداعات', iconName: 'DollarSign' },
    '/deposit-sources': { title: 'مصادر الإيداع', iconName: 'FolderOpen' },
    '/credit': { title: 'الآجل', iconName: 'CreditCard' },
    '/installments': { title: 'التقسيط', iconName: 'Calendar' },
    '/payment-methods': { title: 'طرق الدفع', iconName: 'CreditCard' },
    '/financial-transactions': { title: 'المعاملات المالية', iconName: 'Receipt' },
    '/reports': { title: 'التقارير', iconName: 'TrendingUp' },
    '/analytics': { title: 'التحليلات', iconName: 'TrendingUp' },
    '/shifts': { title: 'الورديات', iconName: 'Clock' },
    '/promotions': { title: 'العروض', iconName: 'DollarSign' },
    '/units': { title: 'الوحدات', iconName: 'Ruler' },
    '/price-types': { title: 'أنواع الأسعار', iconName: 'DollarSign' },
    '/settings': { title: 'الإعدادات', iconName: 'Settings' },
    '/roles-permissions': { title: 'الأدوار والصلاحيات', iconName: 'Shield' },
    '/printer-settings': { title: 'إعدادات الطابعة', iconName: 'Printer' },
    '/print-settings': { title: 'إعدادات الطباعة الموحدة', iconName: 'Printer' },
    '/license-activation': { title: 'تفعيل الترخيص', iconName: 'Shield' },
    '/whatsapp-management': { title: 'الواتساب', iconName: 'MessageSquare' },
    '/whatsapp-campaigns': { title: 'حملات الواتساب', iconName: 'Send' },
    '/restaurant': { title: 'المطعم', iconName: 'ShoppingCart' },
};

// Icon component mapping
export const iconComponents: Record<string, React.ComponentType<{ className?: string }>> = {
    ShoppingCart,
    Users,
    FileText,
    Package,
    FolderOpen,
    TrendingUp,
    DollarSign,
    CreditCard,
    Calendar,
    Clock,
    Ruler,
    Settings,
    Shield,
    UserCheck,
    Printer,
    MessageSquare,
    Send,
    RotateCcw,
    Truck,
    Building2,
    Receipt,
};

const STORAGE_KEY = 'pos-tabs';
const DEFAULT_TAB: Tab = {
    id: 'pos-main',
    path: '/',
    title: 'نقطة البيع',
    iconName: 'ShoppingCart',
    closeable: false, // POS tab is always open
};

export function TabProvider({ children }: { children: ReactNode }) {
    const [tabs, setTabs] = useState<Tab[]>([DEFAULT_TAB]);
    const [activeTabId, setActiveTabId] = useState<string>(DEFAULT_TAB.id);
    const [refreshCounter, setRefreshCounter] = useState<number>(0);

    // Load tabs from localStorage on mount
    useEffect(() => {
        try {
            const saved = localStorage.getItem(STORAGE_KEY);
            if (saved) {
                const { tabs: savedTabs, activeTabId: savedActiveId } = JSON.parse(saved);
                if (savedTabs && savedTabs.length > 0) {
                    // Ensure POS tab exists and is not closeable
                    const hasPos = savedTabs.some((t: Tab) => t.path === '/');
                    if (!hasPos) {
                        savedTabs.unshift(DEFAULT_TAB);
                    } else {
                        // Make sure POS tab is not closeable
                        const posIndex = savedTabs.findIndex((t: Tab) => t.path === '/');
                        if (posIndex >= 0) {
                            savedTabs[posIndex].closeable = false;
                        }
                    }
                    setTabs(savedTabs);
                    setActiveTabId(savedActiveId || savedTabs[0].id);
                }
            }
        } catch (e) {
            console.error('Failed to load tabs from localStorage:', e);
        }
    }, []);

    // Save tabs to localStorage when they change
    useEffect(() => {
        try {
            localStorage.setItem(STORAGE_KEY, JSON.stringify({ tabs, activeTabId }));
        } catch (e) {
            console.error('Failed to save tabs to localStorage:', e);
        }
    }, [tabs, activeTabId]);

    const addTab = (path: string) => {
        // Check if tab for this path already exists
        const existingTab = tabs.find(t => t.path === path);
        if (existingTab) {
            setActiveTabId(existingTab.id);
            return;
        }

        // Get tab info from mapping
        const tabInfo = pathToTabInfo[path] || { title: path, iconName: 'FileText' };

        const newTab: Tab = {
            id: `tab-${Date.now()}`,
            path,
            title: tabInfo.title,
            iconName: tabInfo.iconName,
            closeable: path !== '/', // Only POS tab is not closeable
        };

        setTabs(prev => [...prev, newTab]);
        setActiveTabId(newTab.id);
    };

    const closeTab = (id: string) => {
        const tabToClose = tabs.find(t => t.id === id);
        if (!tabToClose || !tabToClose.closeable) return;

        const tabIndex = tabs.findIndex(t => t.id === id);
        const newTabs = tabs.filter(t => t.id !== id);

        // If closing active tab, switch to adjacent tab
        if (activeTabId === id && newTabs.length > 0) {
            const newActiveIndex = Math.min(tabIndex, newTabs.length - 1);
            setActiveTabId(newTabs[newActiveIndex].id);
        }

        setTabs(newTabs);
    };

    const setActiveTab = (id: string) => {
        const tab = tabs.find(t => t.id === id);
        if (tab) {
            setActiveTabId(id);
        }
    };

    const navigateInCurrentTab = (path: string) => {
        // Update the current tab's path
        setTabs(prev => prev.map(t => {
            if (t.id === activeTabId) {
                const tabInfo = pathToTabInfo[path] || { title: path, iconName: 'FileText' };
                return {
                    ...t,
                    path,
                    title: tabInfo.title,
                    iconName: tabInfo.iconName,
                };
            }
            return t;
        }));
    };

    const refreshActiveTab = () => {
        setRefreshCounter(prev => prev + 1);
    };

    return (
        <TabContext.Provider value={{
            tabs,
            activeTabId,
            refreshCounter,
            addTab,
            closeTab,
            setActiveTab,
            navigateInCurrentTab,
            refreshActiveTab,
        }}>
            {children}
        </TabContext.Provider>
    );
}

export function useTabs() {
    const context = useContext(TabContext);
    if (!context) {
        throw new Error('useTabs must be used within a TabProvider');
    }
    return context;
}

export default TabContext;
