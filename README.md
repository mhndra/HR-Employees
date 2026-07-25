# Analisis Penyebab Employee Attrition

## 01 Problem Statement
Sepanjang tahun 2012 hingga 2022 perusahaan bernama Atlas Labs telah memiliki karyawan dengan total 1470 karyawan dan 237 karyawan diantaranya sudah tidak bekerja di perusahaan ini. Hal ini memberikan attrition rate perusahaan menjadi 16,1%. Besarnya persentase attrition rate membuat perusahaan teknologi ini ingin memantau metrik human resources terkait penilaian karyawan. Selain itu, perusahaan ingin memahami faktor-faktor yang menyebabkan besarnya persentase attrition rate perusahaan.

Maka dari itu, tim analis bersama departemen Human Resources diminta membuat dashboard untuk memantau penilaian karyawan dan menganalisis penyebab besarnya persentase attrition rate perusahaan. Adanya pemantauan metrik karyawan ini, departemen human resources dapat melakukan pengukuran penilaian performa dan kepuasan karyawan, serta mengetahui penyebab besarnya attrition rate dalam rangka mencapai tujuan untuk menurunkan attrition rate pada tahun-tahun berikutnya.

## 02 Collecting Data
Agar mencapai tujuan tersebut, maka tindakan selanjutnya adalah pengumpulan data. Pengumpulan data mempertimbangkan data apa saja yang akan digunakan untuk mengukur penilaian performa dan kepuasan karyawan, serta mengetahui faktor-faktor besarnya attrition rate perusahaan. Data tersebut terdiri dari data diri karyawan, data pekerjaan karyawan, serta data penilaian performa dan kepuasan karyawan. Kumpulan data ini telah dimiliki oleh perusahaan. Oleh karena itu, semua pengumpulan data yang dilakukan bersumber dari perusahaan.

![alt text](images/data_pipeline.png)

Setelah melakukan pengumpulan data, maka data tersebut terlebih dahulu diproses menjadi data terstruktur yang masih mentah dalam bentuk tabel. Data tersebut tersimpan dan dikelola di Microsoft Fabric. Lebih lanjut, tabel-tabel ini tersimpan dalam skema [bronze] di LH_HREmployees lakehouse. Berikut ini informasi mengenai data yang telah diproses menjadi data terstruktur (tabel) yang masih mentah.

| Nama data (tabel)                          | Pemilik       | Sumber data       | Asal format data  | Ukuran    | Catatan                                                   |
|--------------------------------------------|---------------|-------------------|-------------------|-----------|-----------------------------------------------------------|
| LH_HREmployees.bronze.employee             | Perusahaan    | Penyimpanan lokal | CSV file format   | ± 224KB   | Data karyawan tercatat berdasarkan tanggal direkrut       |
| LH_HREmployees.bronze.education_level      | Perusahaan    | Penyimpanan lokal | CSV file format   | ± 117B    | Daftar jenjang pendidikan terakhir karyawan               |
| LH_HREmployees.bronze.performance_rating   | Perusahaan    | Penyimpanan lokal | CSV file format   | ± 286KB   | Data peninjauan penilaian performa dan kepuasan karyawan  |
| LH_HREmployees.bronze.rating_level         | Perusahaan    | Penyimpanan lokal | CSV file format   | ± 125B    | Daftar tingkat pengkategorian penilaian performa karyawan |
| LH_HREmployees.bronze.satisfaction_level   | Perusahaan    | Penyimpanan lokal | CSV file format   | ± 115B    | Daftar tingkat pengkategorian penilaian kepuasan karyawan |

Selanjutnya, data ditransformasikan menjadi data yang siap digunakan untuk analisis lebih lanjut, yaitu visualisasi dan analitik. Proses transformasi menggunakan dimensional modeling - star schema, serta diimplementasikan dan didokumentasikan dengan menggunakan dbt melalui tahapan: 1) silver - staging; 2) silver - intermediate; 3) gold. Setiap melewati tahapan dilakukan testing, seperti missing values, accepted values, accepted range, dan relationships. Hasil akhir dari transformasi data, yaitu di tahap gold, akan disimpan dalam skema [gold] di WH_HREmployees warehouse. Hasil akhir transformasi data inilah yang akan digunakan untuk analisis lebih lanjut.

![alt text](images/star_schema_diagram.png)

Informasi mengenai struktur data yang akan digunakan analisis, disebutkan lebih lanjut di bawah ini:

### 02-1 Tabel dim_date
- Kolom dan tipe data

| Nama kolom    | Tipe data     | Pengelompokkan tipe data              |
|---------------|---------------|---------------------------------------|
| Date          | DATE          | Date data/Primary key                 |
| Day           | INT           | Continuous data/Dimension attribute   |
| Month         | VARCHAR(10)   | Categorical data/Dimension attribute  |
| Quarter       | VARCHAR(5)    | Categorical data/Dimension attribute  |
| Year          | INT           | Continuous data/Dimension attribute   |

### 02-2 Tabel dim_employees_snapshot
- Kolom dan tipe data

| Nama kolom                            | Tipe data     | Pengelompokkan tipe data                      |
|---------------------------------------|---------------|-----------------------------------------------|
| Employee Key                          | VARCHAR(400)  | Surrogate key                                 |
| Employee ID                           | VARCHAR(9)    | Categorical data/Natural key                  |
| Full Name                             | VARCHAR(15)   | Categorical data/Dimension attribute          |
| Gender                                | VARCHAR(20)   | Categorical data/Dimension attribute          |
| Ethnicity                             | VARCHAR(35)   | Categorical data/Dimension attribute          |
| Marital Status                        | VARCHAR(10)   | Categorical data/Dimension attribute          |
| Age                                   | SMALLINT      | Continuous data/Dimension attribute           |
| Age Bin                               | VARCHAR(5)    | Categorical data/Dimension attribute          |
| Age Bin Sorting                       | SMALLINT      | Categorical data/Dimension attribute          |
| State                                 | VARCHAR(5)    | Categorical data/Dimension attribute          |
| Education Level                       | VARCHAR(25)   | Categorical data/Dimension attribute          |
| Education Field                       | VARCHAR(20)   | Categorical data/Dimension attribute          |
| Job Role                              | VARCHAR(25)   | Categorical data/Dimension attribute          |
| Stock Option Level                    | SMALLINT      | Continuous data/Dimension attribute           |
| Department                            | VARCHAR(20)   | Categorical data/Dimension attribute          |
| Business Travel                       | VARCHAR(20)   | Categorical data/Dimension attribute          |
| Hire Date                             | DATE          | Date data/Dimension attribute                 |
| Distance from Employee Home (km)      | SMALLINT      | Continuous data/Dimension attribute           |
| Employee Salary                       | INT           | Continuous data/Dimension attribute           |
| Employee at Company (year)            | SMALLINT      | Continuous data/Dimension attribute           |
| Employee in Most Recent Role (year)   | SMALLINT      | Continuous data/Dimension attribute           |
| Employee Since Last Promotion (year)  | SMALLINT      | Continuous data/Dimension attribute           |
| Employee with CUrrent Manager (year)  | SMALLINT      | Continuous data/Dimension attribute           |
| Is Overtime                           | VARCHAR(3)    | Categorical data/Dimension attribute          |
| Is Attrition                          | VARCHAR(3)    | Categorical data/Dimension attribute          |
| Loaded at (UTC)                       | DATETIME2(0)  | Date and timestamp data                       |
| dbt_scd_id                            | VARCHAR(32)   | SCD Type 2 information                        |
| dbt_updated_at                        | DATETIME2(6)  | SCD Type 2 information                        |
| dbt_valid_from                        | DATETIME2(6)  | SCD Type 2 information                        |
| dbt_valid_to                          | DATETIME2(6)  | SCD Type 2 information                        |

- Kolom referensi

| Nama kolom referensi  | Tujuan kolom  | Tujuan tabel  |
|-----------------------|---------------|---------------|
| Hire Date             | Date          | dim_date      |

### 02-3 Tabel dim_rating_levels
- Kolom dan tipe data

| Nama kolom        | Tipe data     | Pengelompokkan tipe data              |
|-------------------|---------------|---------------------------------------|
| Rating Level Key  | VARCHAR(400)  | Surrogate key                         |
| Rating Level ID   | SMALLINT      | Continuous data/Natural key           |
| Rating Level Name | VARCHAR(20)   | Categorical data/Dimension attribute  |
| Loaded at (UTC)   | DATETIME2(0)  | Date and timestamp data               |

### 02-4 Tabel dim_satisfaction_levels
- Kolom dan tipe data

| Nama kolom                | Tipe data     | Pengelompokkan tipe data              |
|---------------------------|---------------|---------------------------------------|
| Satisfaction Level Key    | VARCHAR(400)  | Surrogate key                         |
| Satisfaction Level ID     | NUMBER(1,0)   | Continuous data/Natural key           |
| Satisfaction Level Name   | VARCHAR(20)   | Categorical data/Dimension attribute  |
| Loaded at (UTC)           | DATETIME2(0)  | Date and timestamp data               |

### 02-5 Tabel fact_employee_ratings
- Kolom dan tipe data

| Nama kolom                            | Tipe data     | Pengelompokkan tipe data  |
|---------------------------------------|---------------|---------------------------|
| Employee Rating Key                   | VARCHAR(400)  | Surrogate key             |
| Employee Key                          | VARCHAR(400)  | Foreign key               |
| Self Rating Level Key                 | VARCHAR(400)  | Foreign key               |
| Manager Rating Level Key              | VARCHAR(400)  | Foreign key               |
| Performance ID                        | VARCHAR(6)    | Degenerate dimension      |
| Review Date                           | DATE          | Date data/Dimension       |
| Training Opportunities within Year    | SMALLINT      | Continuous data/Measure   |
| Training Opportunities Taken          | SMALLINT      | Continuous data/Measure   |
| Loaded at (UTC)                       | DATETIME2(0)  | Date and timestamp data   |

- Kolom referensi

| Nama kolom referensi      | Tujuan kolom      | Tujuan tabel              |
|---------------------------|-------------------|---------------------------|
| Employee Key              | Employee Key      | dim_employees_snapshot    |
| Self Rating Level Key     | Rating Level Key  | dim_rating_levels         |
| Manager Rating Level Key  | Rating Level Key  | dim_rating_levels         |
| Review Date               | Date              | dim_date                  |

### 02-6 Tabel fact_employee_satisfactions
- Kolom dan tipe data

| Nama kolom                                | Tipe data     | Pengelompokkan tipe data  |
|-------------------------------------------|---------------|---------------------------|
| Employee Satisfaction Key                 | VARCHAR(400)  | Surrogate key             |
| Employee Key                              | VARCHAR(400)  | Foreign key               |
| Environment Satisfaction Level Key        | VARCHAR(400)  | Foreign key               |
| Job Satisfaction Level Key                | VARCHAR(400)  | Foreign key               |
| Relationship Satisfaction Level Key       | VARCHAR(400)  | Foreign key               |
| Work Life Balance Satisfaction Level key  | VARCHAR(400)  | Foreign key               |
| Performance ID                            | VARCHAR(6)    | Degenerate dimension      |
| Review Date                               | DATE          | Date data/Dimenstion      |
| Loaded at (UTC)                           | DATETIME2(0)  | Date and timestamp data   |

- Kolom referensi

| Nama kolom referensi                      | Tujuan kolom              | Tujuan tabel              |
|-------------------------------------------|---------------------------|---------------------------|
| Employee Key                              | Employee Key              | dim_employees_snapshot    |
| Environment Satisfaction Level Key        | Satisfaction Level key    | dim_satisfaction_levels   |
| Job Satisfaction Level Key                | Satisfaction Level key    | dim_satisfaction_levels   |
| Relationship Satisfaction Level Key       | Satisfaction Level key    | dim_satisfaction_levels   |
| Work Life Balance Satisfaction Level key  | Satisfaction Level key    | dim_satisfaction_levels   |
| Review Date                               | Date                      | dim_date                  |

## 03 Visualizing Data
Visualisasi data berupa pembuatan dashboard HR Analytics menggunakan Microsoft Fabric Report. Dashboard dibagi menjadi empat halaman. Setiap halaman mewakili analisis faktor-faktor yang mempengaruhi besarnya attrition rate. Empat halaman tersebut adalah sebagai berikut:

### 03-1 Halaman 1 - Overview
Halaman ini menganalisis secara umum perkembangan jumlah karyawan sepanjang tahun 2012 hingga 2022. Selain itu, menganalisis jumlah karyawan yang masih aktif dan tidak aktif, besar attrition rate perusahaan, serta jumlah karyawan yang masih aktif di setiap departemen maupun posisi pekerjaan (job role).

![alt text](images/overview.png)

Halaman ini tidak memiliki filter yang diterapkan. Namun, terdapat chart dengan menggunakan metode drill down dapat melakukan filtering berdasarkan drill down Department → Job Role. Filter yang dimaksud adalah sebagai berikut:
- Filter dan/atau Chart:
    - Total Active Employees by Department and Job Role → jumlah karyawan yang masih aktif setiap departemen maupun setiap posisi pekerjaan dalam sebuah departemen tersebut dengan metode drill down Department → Job Role.

Adapun metrik berupa card maupun chart untuk menvisualisasikan analisis yang dapat dilakukan di halaman ini, yaitu:
- Card:
    - Total Employees → jumlah karyawan.
    - % Attrition Rate → persentase attrition rate.
    - Total Inactive Employees → jumlah karyawan yang tidak aktif.
    - Total Active Employees → jumlah karyawan yang masih aktif.
- Chart:
    - Employee Hiring Trends → perkembangan jumlah karyawan yang masih aktif maupun tidak aktif dengan metode drill down Year → Quarter → Month → Date.
    - Total Active Employees by Department → jumlah karyawan yang masih aktif setiap departemen.

### 03-2 Halaman 2 - Demographics
Halaman ini menganalisis seputar demografi karyawan, seperti umur, jenis kelamin, status pernikahan, dan etnis selama tahun 2012 hingga 2022. Metrik yang diukur berupa jumlah karyawan dan rata-rata gaji karyawan. Selain itu, terdapat analisis korelasi antara kedua metrik tersebut berdasarkan etnis.

![alt text](images/demographics.png)

Halaman ini tidak menerapkan filter untuk visualisasi data. Visualisasi data untuk analisis demografi karyawan dalam halaman ini berupa card, chart, maupun plot. Berikut card, chart, maupun plot yang menjadi metrik di halaman ini, yaitu sebagai berikut:
- Card:
    - Oldest Employee → umur karyawan paling panjang.
    - Youngest Employee → umur karyawan termuda.
- Chart:
    - Total Employees by Age → jumlah karyawan setiap rentang usia.
    - Total Employees by Age and Gender → jumlah karyawan dengan persentase persebaran jenis kelamin di setiap rentang usia.
    - Total Employees by Marital Status → jumlah karyawan setiap status pernikahan.
- Plot:
    - Total Employees and Average Salary by Ethnicity → korelasi jumlah karyawan dan rata-rata gaji karyawan berdasarkan etnis.

### 03-3 Halaman 3 - Performance Tracker
Halaman ini menganalisis perubahan performa secara umum maupun masing-masing karyawan berdasarkan penilaian performa dan kepuasan karyawan setiap kali peninjauan penilaian dilakukan. Analisis meliputi, tanggal karyawan direkrut, tanggal peninjauan terakhir, tanggal peninjauan selanjutnya, penilaian kepuasan karyawan, dan penilaian performa karyawan. Penilaian karyawan diberi nilai dalam rentang nilai 1 sampai 5 dengan masing-masing kategori di setiap tingkat nilainya.

![alt text](images/performance_tracker.png)

Halaman ini memiliki filter, berupa pilihan nama masing-masing karyawan dan secara umum/semua karyawan. Adapun card dan chart yang digunakan untuk menvisualisasikan analisis perubahan performa karyawan. Card dan chart yang dimaksud adalah sebagai berikut:
- Filter:
    - Select employee → pilihan nama masing-masing karyawan atau semua karyawan.
- Card:
    - Start Date → tanggal mulai karyawan direkrut oleh perusahaan.
    - Last Review → tanggal peninjauan penilaian karyawan terakhir.
    - Next Review → tanggal peninjauan penilaian karyawan selanjutnya.
- Chart:
    - Satisfaction Level by Year and Satisfaction Level Name → penilaian kepuasan karyawan beserta pengkategoriannya dengan metode drill down Year → Quarter → Month → Date. Jenis kepuasan yang dinilai, meliputi job satisfaction, environment satisfaction, relationship satisfaction, dan work life balance.
    - Rating Level by Year and Rating Level Name → penilaian performa karyawan beserta pengkategoriannya dengan metode drill down Year → Quarter → Month → Date. Penilaian performa karyawan dinilai oleh diri sendiri dan manajernya.

### 03-4 Halaman 4 - Attrition
Halaman ini menganalisis attrion rate perusahaan berdasarkan perkembangannya, departemen, posisi pekerjaan, pekerjaan dilakukan overtime atau tidak, dan lama karyawan bekerja di perusahaan. Selain itu, menganalisis terhadap korelasi antara attrition rate dengan jumlah karyawan berdasarkan frekuensi perjalanan dinas yang dilakukan karyawan.

![alt text](images/attrition.png)

Halaman ini tidak terdapat filter yang diterapkan. Visualisasi data untuk analisis berupa chart dan plot. Berikut chart dan plot yang digunakan untuk analisis besarnya attrition rate perusahaan, yaitu sebagai berikut:
- Chart:
    - % Attrition Rate by Department → persentase attrition rate setiap departemen.
    - % Attrition Rate by Job Role → persentase attrition rate setiap posisi pekerjaan.
    - % Attrition Rate by Overtime Requirement → persentase attrition rate terhadap kebutuhan pekerjaan dilakukan overtime atau tidak.
    - % Attrition Rate by Tenure → persentase attrition rate berdasarkan lama karyawan bekerja dalam satuan tahun.
    - % Attrition Rate by Year → perkembangan persentase attrition rate dengan metode drill down Year → Quarter → Month → Date.
- Plot:
    - % Attrition Rate and Total Employees by Travel Frequency → korelasi persentase attrition rate dengan jumlah karyawan berdasarkan frekuensi perjalanan dinas.

## 04 Analyzing Data
### 04-1 Descriptive Analytics
![alt text](images/overview_card.png)

Berdasarkan pemantauan dashboard halaman 1, menunjukkan bahwa sepanjang tahun 2012 hingga 2022 perusahaan telah memiliki total karyawan berjumlah 1470 karyawan. Secara rinci, jumlah karyawan aktif sebanyak 1233 karyawan dengan paling banyak berada di departemen Technology. Namun, perlu diperhatikan bahwa tidak sedikit jumlah karyawan yang sudah tidak aktif di perusahaan, yaitu sebanyak 237 karyawan yang tidak aktif. Hal ini perlu disadari bahwa banyaknya karyawan yang tidak aktif selama tahun 2012 hingga 2022 menyebabkan besarnya persentase attrition rate 16,1%.

Hasil dahsboard melakukan filtering dengan drill down Sales Department →
![alt text](images/overview_sales.png)

Hasil dahsboard melakukan filtering dengan drill down Human Resources Department →
![alt text](images/overview_human_resources.png)

Apabila dilihat lebih dalam, baik dari departemen Sales maupun Human Resources, kedua departemen ini memiliki persentase attrition rate lebih besar dibandingkan dengan persentase attrition rate secara keseluruhan, yaitu kurang lebih 19% hingga 20%. Hal ini menimbulkan gangguan terhadap operasional bisnis berupa kekurangan Sumber Daya Manusia (SDM) di posisi pekerjaan tertentu terutama posisi pekerjaan yang membutuhkan jumlah SDM yang banyak, seperti Sales Executive maupun HR Executive. Namun, peningkatan jumlah karyawan telah dilakukan pada tahun-tahun terakhir ini. Dengan ini penyelesaian kekurangan jumlah karyawan telah dilakukan selama tahun-tahun terakhir ini. Akan tetapi, berdasarkan perkembangan jumlah karyawan pada chart Employee Hiring Trends, penambahan jumlah karyawan masih kurang efektif dalam mengurangi attrition rate perusahaan.

![alt text](images/demographics_card_and_chart.png)

Berdasarkan demografi karyawan, distribusi jumlah karyawan berdasarkan umur dan jenis kelamin telah menerapkan equality gender dan berada dalam rentang usia yang produktif. Sedangkan, rata-rata gaji karyawan lebih dari seratus ribu dollar dan kebanyakan karyawan berasal dari etnis White. Analisis berdasarkan demografi karyawan ini menandakan perusahaan cenderung merekrut warga lokal. Namun, tidak menutup kemungkinan merekrut karyawan dari keturunan lain dengan gaji yang tidak terdiskriminasi.

![alt text](images/performance_tracker_estelle_chung.png)

Analisis berdasarkan penilaian performa dan kepuasan karyawan ini, departemen Human Resources dapat melakukan tindakan dukungan terhadap karyawan tertentu yang mengalami penurunan penilaian baik performa maupun kepuasan. Contohnya, seorang karyawan bernama Estelle Chung yang mendapatkan penilaian performa oleh manajernya dengan kategori Need Improvement bisa difasilitasi oleh tim departemen Human Resources agar meningkatkan nilai performanya lagi seperti pada tahun 2019. Bentuk fasilitas yang bisa disediakan oleh tim departemen Human Resources seperti merencanakan pertemuan dengan Estelle Chung untuk diskusi mengenai kebutuhannya dan membuat agenda peningkatan performa Estelle Chung. Namun, tindakan ini membutuhkan waktu yang lama dan tenaga yang banyak untuk melihat seberapa keefektifannya dalam mengurangi attrition rate perusahaan. Maka dari itu, analisis dilakukan lebih lanjut untuk mencari faktor-faktor yang menyebabkan besarnya attrition rate.

### 04-2 Diagnostic Analytics
Berdasarkan analisis sebelumnya, membuktikan bahwa penyelesaian kekurangan jumlah karyawan dengan melakukan penambahan jumlah karyawan pada posisi pekerjaan tertentu bukan menjadi solusi utama untuk menurunkan attrition rate perusahaan. Selain itu, penyelesaian melakukan diskusi dengan setiap karyawan yang mengalami penurunan nilai, membutuhkan waktu yang lama dan tenaga yang banyak untuk memberikan solusi yang tepat. Oleh karena itu, analisis lebih lanjut diperlukan untuk mencari penyebab pasti dari besarnya attrition rate perusahaan.

Berdasarkan metrik penilaian performa dan kepuasan karyawan, menunjukkan bahwa penilaian terhadap karyawan cenderung berkaitan dengan aktivitas kerja masing-masing karyawan. Berdasarkan informasi tersebut, maka pencarian penyebab besarnya attrition rate perusahaan berfokus kepada analisis faktor-faktor pekerjaan yang menghasilkan tingginya attrition rate perusahaan. Faktor-faktor pekerjaan dalam analisis kali ini, berupa departemen karyawan bekerja, posisi pekerjaan karyawan di perusahaan, kebutuhan karyawan untuk bekerja secara overtime atau tidak, lama karyawan bekerja di perusahaan, perkembangan tren attrition rate sepanjang waktu, dan frekuensi perjalanan dinas.

![alt text](images/attrition_tenure.png)

Analisis persentase attrition rate berdasarkan lama karyawan bekerja menunjukkan bahwa persentase attrition rate mengalami kenaikan hingga tahun pertama karyawan bekerja di perusahaan, yaitu sebesar 31% hingga 34%. Hal ini menunjukkan bahwa karyawan mengalami kesulitan dalam penyesuaian diri dengan pekerjaannya hingga tahun pertama bekerja di perusahaan.

![alt text](images/attrition_department_and_job_role.png)

Apabila analisis lebih lanjut, pekerjaan yang berpotensi menyebabkan karyawan mengalami kesulitan di tahun pertamanya hingga keluar dari perusahaan adalah pekerjaan pada posisi Sales Representative di departemen Sales diikuti dengan pekerjaan pada posisi Recruiter di departemen Human Resources.

Hasil dahsboard melakukan filtering pada Sales Representative Job Role →
![alt text](images/attrition_sales_representative.png)

Hasil dahsboard melakukan filtering pada Recruiter Job Role →
![alt text](images/attrition_recruiter.png)

Berdasarkan posisi pekerjaan sebagai Sales Representative, menunjukkan bahwa kesulitan yang dialami karyawan terutama sebagai sebagai Sales Representative adalah karyawan harus mengalami perjalanan dinas dengan frekuensi Frequent Traveller (selalu) dan Some Travel (sering), serta seringkali membutuhkan overtime ketika bekerja. Hal ini juga dialami oleh karyawan sebagai Recruiter yang mana mereka harus melakukan perjalanan dinas dengan frekuensi selalu dan sering, serta terkadang membutuhkan overtime dalam bekerja.

Frekuensi perjalanan dinas dan kebutuhan overtime ketika bekerja inilah menjadi faktor yang mempengaruhi tingginya attrition rate perusahaan sampai 60% selama tahun 2012 hingga 2022. Dengan demikian, departemen Human Resources bisa meninjau ulang kebijakan mengenai waktu kerja ketika berada di luar kantor dan frekuensi perjalanan dinas agar pekerjaan dilakukan tepat waktu dan tidak menyita waktu diluar jam kerja. Selain itu, menerima tanggapan dari karyawan juga menjadi pertimbangan untuk evaluasi tindakan yang telah dilakukan apakah meningkatkan kepuasan dan produktivitas karyawan atau tidak. Hal ini bertujuan untuk menurunkan besar attrition rate sepanjang waktu berikutnya.

## 05 Central Message
Atlas Labs, perusahaan teknologi telah memiliki karyawan dengan total 1470 karyawan selama tahun 2012 hingga 2022. Namun, tidak sedikit karyawan yang sudah tidak aktif di perusahaan. Hal ini menyebabkan persentase attrition rate perusahaan sebesar 16,1%. Persentase attrition rate ini menjadi pertimbangan pembuatan dashboard agar perusahaan bisa memantau performa karyawan dan mencari penyebab besarnya attrition rate tersebut.

Dengan melakukan analisis penyebab besarnya attrition rate, ditemukan bahwa frekuensi perjalanan dinas dan kebutuhan overtime ketika bekerja mempengaruhi tingginya attrition rate sampai 60% selama tahun 2012 hingga 2022. Oleh sebab itu, departemen Human Resources bisa memulai dengan meninjau kembali kebijakan terkait waktu kerja ketika berada di luar kantor dan frekuensi perjalanan dinas. Tindakan evaluasi diperlukan juga dengan menerima tanggapan dari karyawan agar pekerjaan karyawan bisa dilakukan tepat waktu dan tidak menyita waktu diluar jam kerja. Dengan demikian, peningkatan nilai performa dan kepuasan karyawan dapat terjadi dan attrition rate perusahaan semakin menurun pada tahun-tahun berikutnya.
