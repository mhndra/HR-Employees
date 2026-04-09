# Analisis Employee Attrition Berdasarkan Penilaian Performa dan Kepuasan Karyawan

## 01 Problem Statement
Sepanjang tahun 2012 hingga 2022 perusahaan bernama Atlas Labs telah memiliki karyawan dengan total 1470 karyawan dan 237 karyawan diantaranya sudah tidak bekerja di perusahaan ini. Hal ini memberikan attrition rate perusahaan menjadi 16,1%. Besarnya persentase attrition rate membuat perusahaan teknologi ini ingin memantau metrik human resources terkait penilaian karyawan. Selain itu, perusahaan ingin memahami faktor-faktor yang menyebabkan besarnya persentase attrition rate perusahaan.

Maka dari itu, tim analis bersama departemen human resources diminta membuat dashboard untuk memantau penilaian karyawan dan menganalisis penyebab besarnya persentase attrition rate perusahaan. Adanya pemantauan metrik karyawan ini, departemen human resources dapat melakukan pengukuran penilaian performa dan kepuasan karyawan, serta mengetahui penyebab besarnya attrition rate dalam rangka mencapai tujuan untuk menurunkan attrition rate sepanjang tahun-tahun berikutnya.

## 02 Collecting Data
Agar mencapai tujuan tersebut, maka tindakan selanjutnya adalah pengumpulan data. Pengumpulan data mempertimbangkan data apa saja yang akan digunakan untuk mengukur penilaian performa dan kepuasan karyawan, serta mengetahui faktor-faktor besarnya attrition rate perusahaan. Data tersebut terdiri dari data diri karyawan, data pekerjaan karyawan, serta data penilaian performa dan kepuasan karyawan. Kumpulan data ini telah dimiliki oleh perusahaan. Oleh karena itu, semua pengumpulan data yang dilakukan bersumber dari perusahaan.

Setelah melakukan pengumpulan data, maka data tersebut terlebih dahulu diproses menjadi data terstruktur yang masih mentah dalam bentuk tabel. Data tersebut tersimpan dan dikelola di Snowflake. Lebih lanjut, tabel-tabel ini tersimpan dalam skema PUBLIC di database HR_EMPLOYEES. Berikut ini informasi mengenai data yang telah diproses menjadi data terstruktur (tabel) yang masih mentah.

| Nama data (tabel)     | Pemilik       | Sumber data   | Asal format data  | Ukuran    | Catatan                                                   |
|-----------------------|---------------|---------------|-------------------|-----------|-----------------------------------------------------------|
| EMPLOYEES             | Perusahaan    | AWS S3 bucket | CSV file format   | ± 224KB   | Data karyawan tercatat berdasarkan tanggal direkrut       |
| EDUCATION_LEVELS      | Perusahaan    | AWS S3 bucket | CSV file format   | ± 117B    | Daftar jenjang pendidikan terakhir karyawan               |
| PERFORMANCE_RATINGS   | Perusahaan    | AWS S3 bucket | CSV file format   | ± 286KB   | Data peninjauan penilaian performa dan kepuasan karyawan  |
| RATING_LEVELS         | Perusahaan    | AWS S3 bucket | CSV file format   | ± 125B    | Daftar tingkat pengkategorian penilaian performa karyawan |
| SATISFACTION_LEVELS   | Perusahaan    | AWS S3 bucket | CSV file format   | ± 115B    | Daftar tingkat pengkategorian penilaian kepuasan karyawan |

Selanjutnya, data ditransformasikan menjadi data yang siap digunakan untuk analisis lebih lanjut, yaitu visualisasi dan analitik. Proses transformasi menggunakan dimensional modeling - star schema, serta diimplementasikan dan didokumentasikan dengan menggunakan dbt melalui tahapan: 1) staging; 2) intermediate; 3) marts. Setiap melewati tahapan dilakukan testing, seperti missing values, accepted values, accepted range, dan relationships. Hasil akhir dari transformasi data, yaitu di tahap marts, akan disimpan dalam skema PROD_MARTS di database HR_EMPLOYEES. Hasil akhir transformasi data inilah yang akan digunakan untuk analisis lebih lanjut.

Eksplorasi data juga dilakukan untuk menambah pemahaman terkait informasi data yang telah dikumpulkan. Explorasi data yang telah dilakukan, dijelaskan lebih lanjut pada file berikut → [03_exploratory_data_analysis.ipynb](./notebooks/03_exploratory_data_analysis.ipynb). Namun, informasi mengenai struktur data yang akan digunakan analisis, disebutkan lebih lanjut di bawah ini:

### 02-1-1 Tabel DIM_EMPLOYEES_SNAPSHOT
- Kolom dan tipe data

| Nama kolom                                | Tipe data         | Pengelompokkan tipe data  |
|-------------------------------------------|-------------------|---------------------------|
| EMPLOYEE_KEY                              | VARCHAR(9)        | Primary key               |
| FIRST_NAME                                | VARCHAR(15)       | Categorical data          |
| LAST_NAME                                 | VARCHAR(30)       | Categorical data          |
| GENDER                                    | VARCHAR(20)       | Categorical data          |
| ETHNICITY                                 | VARCHAR(35)       | Categorical data          |
| MARITAL_STATUS                            | VARCHAR(10)       | Categorical data          |
| AGE                                       | NUMBER(2,0)       | Categorical data          |
| STATE                                     | VARCHAR(5)        | Categorical data          |
| EDUCATION_LEVEL                           | VARCHAR(25)       | Categorical data          |
| EDUCATION_FIELD                           | VARCHAR(20)       | Categorical data          |
| JOB_ROLE                                  | VARCHAR(25)       | Categorical data          |
| STOCK_OPTION_LEVEL                        | NUMBER(1,0)       | Categorical data          |
| DEPARTMENT                                | VARCHAR(20)       | Categorical data          |
| BUSINESS_TRAVEL                           | VARCHAR(20)       | Categorical data          |
| HIRE_DATE                                 | DATE              | Date and timestamp data   |
| DISTANCE_FROM_HOME_KM_BY_EMPLOYEE         | NUMBER(3,0)       | Categorical data          |
| SALARY_BY_EMPLOYEE                        | NUMBER(6,0)       | Categorical data          |
| YEARS_AT_COMPANY_BY_EMPLOYEE              | NUMBER(2,0)       | Categorical data          |
| YEARS_IN_MOST_RECENT_ROLE_BY_EMPLOYEE     | NUMBER(2,0)       | Categorical data          |
| YEARS_SINCE_LAST_PROMOTION_BY_EMPLOYEE    | NUMBER(2,0)       | Categorical data          |
| YEARS_WITH_CURRENT_MANAGER_BY_EMPLOYEE    | NUMBER(2,0)       | Categorical data          |
| IS_OVERTIME                               | VARCHAR(3)        | Categorical data          |
| IS_ATTRITION                              | VARCHAR(3)        | Categorical data          |
| DBT_SCD_ID                                | VARCHAR(32)       | SCD Type 2 information    |
| DBT_UPDATED_AT                            | TIMESTAMP_NTZ(9)  | SCD Type 2 information    |
| DBT_VALID_FROM                            | TIMESTAMP_NTZ(9)  | SCD Type 2 information    |
| DBT_VALID_TO                              | TIMESTAMP_NTZ(9)  | SCD Type 2 information    |

### 02-2 Tabel DIM_RATING_LEVELS
- Kolom dan tipe data

| Nama kolom        | Tipe data     | Pengelompokkan tipe data  |
|-------------------|---------------|---------------------------|
| RATING_LEVEL_KEY  | NUMBER(1,0)   | Primary key               |
| RATING_LEVEL_NAME | VARCHAR(20)   | Categorical data          |

### 02-3 Tabel DIM_SATISFACTION_LEVELS
- Kolom dan tipe data

| Nama kolom                | Tipe data     | Pengelompokkan tipe data  |
|---------------------------|---------------|---------------------------|
| SATISFACTION_LEVEL_KEY    | NUMBER(1,0)   | Primary key               |
| SATISFACTION_LEVEL_NAME   | VARCHAR(20)   | Categorical data          |

### 02-4 Tabel FCT_EMPLOYEE_RATINGS
- Kolom dan tipe data

| Nama kolom                            | Tipe data     | Pengelompokkan tipe data      |
|---------------------------------------|---------------|-------------------------------|
| RATING_KEY                            | VARCHAR(6)    | Primary key                   |
| EMPLOYEE_KEY                          | VARCHAR(9)    | Foreign key/categorical data  |
| REVIEW_DATE                           | DATE          | Date and timestamp data       |
| TRAINING_OPPORTUNITIES_WITHIN_YEAR    | NUMBER(1,0)   | Continuous data               |
| TRAINING_OPPORTUNITIES_TAKEN          | NUMBER(1,0)   | Continuous data               |
| SELF_RATING_LEVEL                     | NUMBER(1,0)   | Foreign key/continuous data   |
| MANAGER_RATING_LEVEL                  | NUMBER(1,0)   | Foreign key/continuous data   |

- Kolom referensi

| Nama kolom referensi  | Tujuan kolom      | Tujuan tabel              |
|-----------------------|-------------------|---------------------------|
| EMPLOYEE_KEY          | EMPLOYEE_KEY      | DIM_EMPLOYEES_SNAPSHOT    |
| SELF_RATING_LEVEL     | RATING_LEVEL_KEY  | DIM_RATING_LEVELS         |
| MANAGER_RATING_LEVEL  | RATING_LEVEL_KEY  | DIM_RATING_LEVELS         |

### 02-5 Tabel FCT_EMPLOYEE_SATISFACTIONS
- Kolom dan tipe data

| Nama kolom                            | Tipe data     | Pengelompokkan tipe data      |
|---------------------------------------|---------------|-------------------------------|
| SATISFACTION_KEY                      | VARCHAR(6)    | Primary key                   |
| EMPLOYEE_KEY                          | VARCHAR(9)    | Foreign key/categorical data  |
| REVIEW_DATE                           | DATE          | Date and timestamp data       |
| ENVIRONMENT_SATISFACTION_LEVEL        | NUMBER(1,0)   | Foreign key/continuous data   |
| JOB_SATISFACTION_LEVEL                | NUMBER(1,0)   | Foreign key/continuous data   |
| RELATIONSHIP_SATISFACTION_LEVEL       | NUMBER(1,0)   | Foreign key/continuous data   |
| WORK_LIFE_BALANCE_SATISFACTION_LEVEL  | NUMBER(1,0)   | Foreign key/continuous data   |

- Kolom referensi

| Nama kolom referensi                  | Tujuan kolom              | Tujuan tabel              |
|---------------------------------------|---------------------------|---------------------------|
| EMPLOYEE_KEY                          | EMPLOYEE_KEY              | DIM_EMPLOYEES_SNAPSHOT    |
| ENVIRONMENT_SATISFACTION_LEVEL        | SATISFACTION_LEVEL_KEY    | DIM_SATISFACTION_LEVELS   |
| JOB_SATISFACTION_LEVEL                | SATISFACTION_LEVEL_KEY    | DIM_SATISFACTION_LEVELS   |
| RELATIONSHIP_SATISFACTION_LEVEL       | SATISFACTION_LEVEL_KEY    | DIM_SATISFACTION_LEVELS   |
| WORK_LIFE_BALANCE_SATISFACTION_LEVEL  | SATISFACTION_LEVEL_KEY    | DIM_SATISFACTION_LEVELS   |

## 03 Visualizing Data
Visualisasi data berupa pembuatan dashboard HR Analytics menggunakan Power BI. Dashboard dibagi menjadi empat halaman. Setiap halaman mewakili analisis faktor-faktor yang mempengaruhi besarnya attrition rate. Empat halaman tersebut adalah sebagai berikut:

### 03-1 Halaman 1 - Overview
Halaman ini menganalisis secara umum perkembangan jumlah karyawan sepanjang tahun 2012 hingga 2022. Selain itu, menganalisis jumlah karyawan yang masih aktif dan tidak aktif, besar attritin rate perusahaan, serta jumlah karyawan yang masih aktif di setiap departemen maupun posisi pekerjaan (job role).

![alt text](notebooks/images/overview.png)

Halaman ini tidak memiliki filter yang diterapkan. Adapun metrik berupa card maupun chart untuk menvisualisasikan analisis yang dapat dilakukan di halaman ini, yaitu:
- Card:
    - Total Employees → jumlah karyawan.
    - % Attrition Rate → persentase attrition rate.
    - Total Inactive Employees → jumlah karyawan yang tidak aktif.
    - Total Active Employees → jumlah karyawan yang masih aktif.
- Chart:
    - Employee Hiring Trends → perkembangan jumlah karyawan yang masih aktif maupun tidak aktif dengan metode drill down Year → Quarter → Month → Date.
    - Total Active Employees by Department → jumlah karyawan yang masih aktif setiap departemen.
    - Total Active Employees by Department and Job Role → jumlah karyawan yang masih aktif setiap departemen maupun setiap posisi pekerjaan dengan metode drill down Department → Job Role.

### 03-2 Halaman 2 - Demographics
Halaman ini menganalisis seputar demografi karyawan, seperti umur, jenis kelamin, status pernikahan, dan etnis selama tahun 2012 hingga 2022. Metrik yang diukur berupa jumlah karyawan dan rata-rata gaji karyawan. Selain itu, terdapat analisis korelasi antara kedua metrik tersebut berdasarkan etnis.

![alt text](notebooks/images/demographics.png)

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

![alt text](notebooks/images/performance_tracker.png)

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

![alt text](notebooks/images/attrition.png)

Halaman ini tidak terdapat filter yang diterapkan. Visualisasi data untuk analisis berupa chart dan plot. Berikut chart dan plot yang digunakan untuk analisis besarnya attrition rate perusahaan, yaitu sebagai berikut:
- Chart:
    - % Attrition Rate by Department → persentase attrition rate setiap departemen.
    - % Attrition Rate by Job Role → persentase attrition rate setiap posisi pekerjaan.
    - % Attrition Rate by Overtime Requirement → persentase attrition rate terhadap kebutuan pekerjaan dilakukan overtime atau tidak.
    - % Attrition Rate by Year → perkembangan persentase attrition rate dengan metode drill down Year → Quarter → Month → Date.
- Plot:
    - % Attrition Rate and Total Employees by Travel Frequency → korelasi persentase attrition rate dengan jumlah karyawan berdasarkan frekuensi perjalanan dinas.