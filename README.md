<div align="center">

# 🐱 MeowVision AI — ระบบจำแนกสายพันธุ์แมว 66 สายพันธุ์
### Deep Computer Vision Web Application (ConvNeXt-Tiny + PyTorch + Streamlit)
**"ถ่ายรูปหรืออัปโหลดน้องแมว แล้วให้ AI ช่วยจำแนกสายพันธุ์พร้อมวิเคราะห์คุณภาพภาพในคลิกเดียว"**

<p>
  <a href="https://cat-breed-classifier-pykoqmu7mjjmnjmzkpk9wr.streamlit.app/">
    <img src="https://img.shields.io/badge/🚀%20Live%20Demo-เปิดใช้งานออนไลน์-FF4B4B?style=for-the-badge&logo=streamlit&logoColor=white" alt="Live Demo" />
  </a>
  <img src="https://img.shields.io/badge/PyTorch-ConvNeXt--Tiny-EE4C2C?style=for-the-badge&logo=pytorch&logoColor=white" alt="PyTorch ConvNeXt-Tiny" />
  <img src="https://img.shields.io/badge/Classes-66%20สายพันธุ์-10B981?style=for-the-badge" alt="66 Breeds" />
  <img src="https://img.shields.io/badge/Val%20Top--5%20Acc-87.34%25-7C3AED?style=for-the-badge" alt="Top-5 Accuracy 87.34%" />
  <img src="https://img.shields.io/badge/License-MIT-0284C7?style=for-the-badge" alt="MIT License" />
</p>

<p>
  <a href="#-ภาพรวมโปรเจกต์">💡 ภาพรวม</a> •
  <a href="#-จุดเด่นและฟังก์ชันการทำงาน">✨ จุดเด่น</a> •
  <a href="#-สถาปัตยกรรมและกระบวนการพัฒนา">🧠 สถาปัตยกรรม</a> •
  <a href="#-วิธีดาวน์โหลดและรันใช้งานทันที">🚀 ติดตั้งและรัน</a> •
  <a href="#-โครงสร้างโปรเจกต์">📁 โครงสร้างไฟล์</a> •
  <a href="#-คณะผู้จัดทำ">👥 ผู้จัดทำ</a>
</p>

</div>

---

## 💡 ภาพรวมโปรเจกต์

**MeowVision AI** คือเว็บแอปพลิเคชันปัญญาประดิษฐ์ด้าน **Computer Vision** สำหรับจำแนกสายพันธุ์แมวสากลจำนวน **66 สายพันธุ์** (รวมถึงแมวไทย เช่น วิเชียรมาศ, โคราช/สีสวาด และขาวมณี) พัฒนาด้วย **Streamlit** และโมเดล **ConvNeXt-Tiny** ที่ผ่านกระบวนการทำความสะอาดข้อมูลภาพ (**Image Data Cleaning & Preprocessing Pipeline**) และเทคนิค **CutMix Augmentation**

> 🌐 **ทดลองใช้งานออนไลน์ได้ทันที ไม่ต้องติดตั้ง:**  
> 👉 [https://cat-breed-classifier-pykoqmu7mjjmnjmzkpk9wr.streamlit.app/](https://cat-breed-classifier-pykoqmu7mjjmnjmzkpk9wr.streamlit.app/)

---

## ✨ จุดเด่นและฟังก์ชันการทำงาน

| ฟีเจอร์ | รายละเอียด |
| :--- | :--- |
| 📂 **รองรับหลายช่องทางนำเข้าภาพ** | อัปโหลดไฟล์รูปภาพ (`JPG`, `JPEG`, `PNG`) หรือเปิดกล้อง **Webcam / มือถือ** เพื่อสแกนสดได้ทันที |
| 🔍 **ระบบตรวจสอบคุณภาพภาพอัตโนมัติ** | ตรวจจับความคมชัดด้วย **Laplacian Variance** ($\ge 100$) และประเมินระดับแสงสว่างเฉลี่ยก่อนส่งเข้าโมเดล |
| 🏆 **ผลวิเคราะห์ Top-5 Confidence** | แสดงสายพันธุ์อันดับ 1 พร้อมเปอร์เซ็นต์ความมั่นใจ และกราฟแจกแจงความเป็นไปได้ 5 อันดับแรก |
| 📖 **สารานุกรมข้อมูลสายพันธุ์แมว** | แสดงถิ่นกำเนิด ไอคอน บุคลิก และเอกลักษณ์ของสายพันธุ์ที่ตรวจพบโดยอัตโนมัติ |
| ⚡ **บีบอัดโมเดลระดับ FP16** | บีบอัดไฟล์น้ำหนักโมเดล `cat_breed_model.pth` เหลือเพียง **~57 MB** ทำงานรวดเร็วทั้งบน CPU และ GPU |

---

## 🧠 สถาปัตยกรรมและกระบวนการพัฒนา

```mermaid
flowchart LR
    A["Raw Dataset (Kaggle API)"] --> B["Data Cleaning & EDA (Laplacian + pHash)"]
    B --> C["Stratified Group Split (No Data Leakage)"]
    C --> D["ConvNeXt-Tiny Training (CutMix + Label Smoothing)"]
    D --> E["FP16 Compression (~57 MB)"]
    E --> F["Streamlit Web App Deployment"]
```

### สเปกโมเดล (Model Specifications)
- **Backbone:** `ConvNeXt-Tiny` (Pretrained ImageNet + Custom Classifier Head with Dropout `0.4`)
- **Input Resolution:** `224 × 224 px` (ImageNet Normalization)
- **Regularization:** CutMix Augmentation + Label Smoothing (`0.1`)
- **Optimizer & Scheduler:** AdamW + Cosine Annealing Decay
- **Validation Top-5 Accuracy:** **87.34%**

---

## 🚀 วิธีดาวน์โหลดและรันใช้งานทันที

โปรเจกต์นี้มีไฟล์โมเดล `cat_breed_model.pth` และรายชื่อ 66 สายพันธุ์ (`class_names.json`) อยู่ในรีโปครบแล้ว สามารถโหลดไปรันบนเครื่องได้ทันทีครับ!

### ความต้องการของระบบ
- **Python 3.9 – 3.12** (แนะนำ Python 3.10 หรือ 3.11)
- RAM อย่างน้อย 4 GB (รองรับทั้ง CPU และ NVIDIA GPU CUDA)

### วิธีที่ 1: รันแบบ 1 คลิกบน Windows (แนะนำ ⚡)
1. กดปุ่ม **Code → Download ZIP** แล้วแตกไฟล์ (หรือ `git clone`)
2. ดับเบิลคลิกไฟล์ **`run.bat`**
3. ระบบจะติดตั้งไลบรารีที่จำเป็นจาก `requirements.txt` และเปิดหน้าเว็บ **MeowVision AI** บนเบราว์เซอร์ให้อัตโนมัติ

### วิธีที่ 2: รันผ่าน Terminal / Command Line
```bash
# 1. โคลนโปรเจกต์
git clone https://github.com/newsoyes/cat-breed-classifier.git
cd cat-breed-classifier

# 2. (แนะนำ) สร้าง Virtual Environment
python -m venv .venv
.venv\Scripts\activate    # สำหรับ Windows
# source .venv/bin/activate # สำหรับ macOS / Linux

# 3. ติดตั้งไลบรารีที่จำเป็น
pip install -r requirements.txt

# 4. เปิดใช้งานเว็บแอป
streamlit run app.py
```
จากนั้นเปิดเบราว์เซอร์ไปที่ **`http://localhost:8501`** ได้เลยครับ 🐾

---

## 📁 โครงสร้างโปรเจกต์

```text
cat-breed-classifier/
├── app.py                  # โค้ดหลักเว็บแอป Streamlit + ระบบ Quality Audit & Inference
├── cat_breed_model.pth     # น้ำหนักโมเดล ConvNeXt-Tiny (FP16 ~57 MB) พร้อมใช้งานทันที
├── class_names.json        # รายชื่อสายพันธุ์แมวทั้ง 66 สายพันธุ์
├── requirements.txt        # รายการไลบรารีที่จำเป็นสำหรับการรันแอป
├── run.bat                 # สคริปต์กดดับเบิลคลิกรันได้ทันทีบน Windows
├── .devcontainer/          # ตั้งค่า GitHub Codespaces / Dev Container
├── LICENSE                 # สัญญาอนุญาต MIT
└── README.md               # คู่มือการใช้งานภาษาไทย
```

---

## 👥 คณะผู้จัดทำ

โครงงานนี้เป็นส่วนหนึ่งของรายวิชา **การประมวลผลภาพดิจิทัลและการเตรียมข้อมูล (Image Dataset Cleaning & Machine Learning Pipeline)**  
หัวข้อโครงงาน: *End-to-End Image Cleaning Pipeline to Cat Breed Classification Web Application*

| รหัสนักศึกษา | ชื่อ–นามสกุล |
| :---: | :--- |
| `066` | นางสาวปทิตตา จันทร์ณีย์ |
| `073` | นายคีตนัทธ์ มีบุญ |
| `074` | นายชัชชัย ใยมาก ([@newsoyes](https://github.com/newsoyes)) |
| `076` | นายธนภัทร เนตรสง่า |

- **Repository Pipeline ต้นทาง:** [Data-Cleaning-Preprocessing-Pipeline](https://github.com/yuulululu/Data-Cleaning-Preprocessing-Pipeline-)
- **Live Web App:** [MeowVision AI on Streamlit Cloud](https://cat-breed-classifier-pykoqmu7mjjmnjmzkpk9wr.streamlit.app/)

---

## 📄 สัญญาอนุญาต (License)

เผยแพร่ภายใต้สัญญาอนุญาต [MIT License](LICENSE) สามารถนำไปศึกษาและพัฒนาต่อยอดได้ครับ
