import { useRef, useEffect } from 'react';
import QRCode from 'qrcode';
import JsBarcode from 'jsbarcode';
import { Button } from '@/components/ui/button';
import { Input } from '@/components/ui/input';
import { Label } from '@/components/ui/label';
import { Switch } from '@/components/ui/switch';
import {
    Dialog,
    DialogContent,
    DialogHeader,
    DialogTitle,
} from '@/components/ui/dialog';
import { useState } from 'react';
import { Printer } from 'lucide-react';

interface Product {
    id: string;
    nameAr: string;
    barcode?: string;
    price: number;
}

interface PrintProductLabelsProps {
    product: Product;
    open: boolean;
    onOpenChange: (open: boolean) => void;
}

export function PrintProductLabels({ product, open, onOpenChange }: PrintProductLabelsProps) {
    const [copies, setCopies] = useState(3);
    const [showPrice, setShowPrice] = useState(true);
    const [useQRCode, setUseQRCode] = useState(false);
    const labelsRef = useRef<HTMLDivElement>(null);

    useEffect(() => {
        if (open && labelsRef.current) {
            generateLabels();
        }
    }, [open, product, copies, showPrice, useQRCode]);

    const generateLabels = async () => {
        if (!labelsRef.current) return;

        labelsRef.current.innerHTML = '';

        for (let i = 0; i < copies; i++) {
            const labelDiv = document.createElement('div');
            labelDiv.className = 'product-label';

            const productNameDiv = document.createElement('div');
            productNameDiv.className = 'product-name';
            productNameDiv.textContent = product.nameAr;
            labelDiv.appendChild(productNameDiv);

            if (useQRCode && product.barcode) {
                // Generate QR Code (offline)
                const qrCanvas = document.createElement('canvas');
                qrCanvas.className = 'qr-code';
                try {
                    await QRCode.toCanvas(qrCanvas, product.barcode, {
                        width: 80,
                        height: 80,
                        margin: 1,
                        errorCorrectionLevel: 'M',
                    });
                    labelDiv.appendChild(qrCanvas);
                } catch (err) {
                    console.error('QR Code error:', err);
                }

                const barcodeNumDiv = document.createElement('div');
                barcodeNumDiv.className = 'barcode-number';
                barcodeNumDiv.textContent = product.barcode;
                labelDiv.appendChild(barcodeNumDiv);
            } else if (product.barcode) {
                // Generate Barcode
                const barcodeSvg = document.createElementNS('http://www.w3.org/2000/svg', 'svg');
                barcodeSvg.classList.add('barcode');
                barcodeSvg.id = `barcode-${i}`;
                labelDiv.appendChild(barcodeSvg);

                try {
                    JsBarcode(`#barcode-${i}`, product.barcode, {
                        format: 'EAN13',
                        width: 1.5,
                        height: 20,
                        displayValue: false,
                        margin: 0,
                    });
                } catch (e) {
                    try {
                        JsBarcode(`#barcode-${i}`, product.barcode, {
                            format: 'CODE128',
                            width: 1.5,
                            height: 20,
                            displayValue: false,
                            margin: 0,
                        });
                    } catch (e2) {
                        console.error('Barcode error:', e2);
                    }
                }

                const barcodeNumDiv = document.createElement('div');
                barcodeNumDiv.className = 'barcode-number';
                barcodeNumDiv.textContent = product.barcode;
                labelDiv.appendChild(barcodeNumDiv);
            }

            if (showPrice) {
                const priceDiv = document.createElement('div');
                priceDiv.className = 'price';
                priceDiv.textContent = `${product.price.toFixed(2)} ج.م`;
                labelDiv.appendChild(priceDiv);
            }

            labelsRef.current.appendChild(labelDiv);
        }
    };

    const handlePrint = () => {
        window.print();
    };

    return (
        <Dialog open={open} onOpenChange={onOpenChange}>
            <DialogContent className="max-w-4xl max-h-[90vh]" dir="rtl">
                <DialogHeader>
                    <DialogTitle>طباعة ملصقات المنتج</DialogTitle>
                </DialogHeader>

                <div className="space-y-4">
                    {/* Controls */}
                    <div className="grid grid-cols-2 gap-4 p-4 bg-muted rounded-lg">
                        <div className="space-y-2">
                            <Label htmlFor="copies">عدد النسخ</Label>
                            <Input
                                id="copies"
                                type="number"
                                min="1"
                                max="20"
                                value={copies}
                                onChange={(e) => setCopies(parseInt(e.target.value) || 1)}
                            />
                        </div>

                        <div className="space-y-2">
                            <Label>الخيارات</Label>
                            <div className="flex items-center gap-4">
                                <div className="flex items-center gap-2">
                                    <Switch
                                        id="showPrice"
                                        checked={showPrice}
                                        onCheckedChange={setShowPrice}
                                    />
                                    <Label htmlFor="showPrice" className="cursor-pointer">
                                        إظهار السعر
                                    </Label>
                                </div>

                                {product.barcode && (
                                    <div className="flex items-center gap-2">
                                        <Switch
                                            id="useQRCode"
                                            checked={useQRCode}
                                            onCheckedChange={setUseQRCode}
                                        />
                                        <Label htmlFor="useQRCode" className="cursor-pointer">
                                            QR Code
                                        </Label>
                                    </div>
                                )}
                            </div>
                        </div>
                    </div>

                    {/* Preview */}
                    <div className="border rounded-lg p-4 bg-gray-50 max-h-[400px] overflow-auto">
                        <div ref={labelsRef} className="labels-preview" />
                    </div>

                    {/* Action Buttons */}
                    <div className="flex justify-end gap-2">
                        <Button variant="outline" onClick={() => onOpenChange(false)}>
                            إلغاء
                        </Button>
                        <Button onClick={handlePrint} className="gap-2">
                            <Printer className="h-4 w-4" />
                            طباعة
                        </Button>
                    </div>
                </div>

                <style>{`
          @media print {
            body * {
              visibility: hidden;
            }
            .labels-preview,
            .labels-preview * {
              visibility: visible;
            }
            .labels-preview {
              position: absolute;
              left: 0;
              top: 0;
            }
          }

          @page {
            size: 1.36in 0.98in;
            margin: 0;
          }

          .labels-preview {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
          }

          .product-label {
            width: 1.36in;
            height: 0.98in;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 1mm;
            page-break-after: always;
            text-align: center;
            overflow: hidden;
            background: white;
            border: 1px solid #ccc;
            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
          }

          .product-name {
            font-size: 10px;
            font-weight: 700;
            margin-bottom: 1mm;
            overflow: hidden;
            text-overflow: ellipsis;
            white-space: nowrap;
            max-width: 100%;
            line-height: 1.2;
          }

          .barcode {
            width: 100%;
            max-width: 30mm;
            height: 20px;
          }

          .qr-code {
            width: 80px;
            height: 80px;
            margin: 2px 0;
          }

          .barcode-number {
            font-size: 8px;
            font-family: 'Courier New', monospace;
            font-weight: 600;
            margin-top: 0.5mm;
            letter-spacing: 0.5px;
          }

          .price {
            font-size: 10px;
            font-weight: 700;
            margin-top: 1mm;
          }
        `}</style>
            </DialogContent>
        </Dialog>
    );
}

export default PrintProductLabels;
