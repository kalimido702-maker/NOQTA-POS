import React from 'react';
import { AlertTriangle, Phone, Mail, MessageCircle } from 'lucide-react';
import { Card, CardContent } from '@/components/ui/card';
import { Button } from '@/components/ui/button';

/**
 * صفحة انتهاء الفترة التجريبية
 * تظهر عندما تنتهي الـ 24 ساعة ولا يمكن تجاوزها
 */
const DemoExpiredPage: React.FC = () => {
    const handleContact = (method: 'whatsapp' | 'phone' | 'email') => {
        switch (method) {
            case 'whatsapp':
                window.open('https://wa.me/201000000000?text=مرحباً، أريد الاشتراك في نظام محلي POS', '_blank');
                break;
            case 'phone':
                window.open('tel:+201000000000', '_blank');
                break;
            case 'email':
                window.open('mailto:info@example.com?subject=طلب اشتراك - محلي POS', '_blank');
                break;
        }
    };

    return (
        <div className="min-h-screen bg-gradient-to-br from-gray-900 via-gray-800 to-gray-900 flex items-center justify-center p-4" dir="rtl">
            <Card className="max-w-lg w-full bg-gray-800/50 border-gray-700 backdrop-blur-sm">
                <CardContent className="p-8 text-center">
                    {/* Icon */}
                    <div className="inline-flex items-center justify-center w-20 h-20 rounded-full bg-amber-500/20 mb-6">
                        <AlertTriangle className="h-10 w-10 text-amber-500" />
                    </div>

                    {/* Title */}
                    <h1 className="text-3xl font-bold text-white mb-4">
                        انتهت الفترة التجريبية
                    </h1>

                    {/* Description */}
                    <p className="text-gray-400 mb-2 text-lg">
                        شكراً لتجربتك نظام <span className="text-primary font-semibold">محلي POS</span>
                    </p>
                    <p className="text-gray-500 mb-8">
                        لقد انتهت فترة التجربة المجانية (24 ساعة).
                        <br />
                        للاستمرار في استخدام النظام، يرجى التواصل معنا للاشتراك.
                    </p>

                    {/* Features reminder */}
                    <div className="bg-gray-700/30 rounded-lg p-4 mb-8 text-right">
                        <p className="text-gray-300 font-medium mb-2">مميزات الاشتراك:</p>
                        <ul className="text-gray-400 text-sm space-y-1">
                            <li>✓ نظام نقاط بيع متكامل</li>
                            <li>✓ إدارة المخزون والمنتجات</li>
                            <li>✓ تقارير وإحصائيات شاملة</li>
                            <li>✓ دعم فني مستمر</li>
                            <li>✓ تحديثات مجانية</li>
                        </ul>
                    </div>

                    {/* Contact buttons */}
                    <div className="space-y-3">
                        <Button
                            onClick={() => handleContact('whatsapp')}
                            className="w-full bg-green-600 hover:bg-green-700 text-white gap-2"
                        >
                            <MessageCircle className="h-5 w-5" />
                            تواصل عبر واتساب
                        </Button>

                        <div className="flex gap-3">
                            <Button
                                onClick={() => handleContact('phone')}
                                variant="outline"
                                className="flex-1 border-gray-600 text-gray-300 hover:bg-gray-700 gap-2"
                            >
                                <Phone className="h-4 w-4" />
                                اتصل بنا
                            </Button>
                            <Button
                                onClick={() => handleContact('email')}
                                variant="outline"
                                className="flex-1 border-gray-600 text-gray-300 hover:bg-gray-700 gap-2"
                            >
                                <Mail className="h-4 w-4" />
                                راسلنا
                            </Button>
                        </div>
                    </div>

                    {/* Footer */}
                    <p className="text-gray-600 text-xs mt-8">
                        نظام محلي POS - جميع الحقوق محفوظة © {new Date().getFullYear()}
                    </p>
                </CardContent>
            </Card>
        </div>
    );
};

export default DemoExpiredPage;
