<%@ page isELIgnored="true" %>
<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Demo Swadesa</title>

  <link
    href="https://fonts.googleapis.com/css2?family=Lexend:wght@300;400;500;700&display=swap"
    rel="stylesheet"
  />

<style>
    /*========================== GLOBAL & BASE STYLES ==========================*/

    /*------- Reset & Body -------*/
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body {
      font-family: 'Lexend', sans-serif;
      background: #f0f0f0;
      position: relative;
      transition: background 0.3s, color 0.3s;
      overflow-x: hidden;
    }

    input {
      width: 100%;
      padding: 10px;
      margin: 6px 0;
      border: 1px solid #333;
      border-radius: 6px;
      background-color: #222;
      color: #fff;
      box-sizing: border-box;
    }

    input::placeholder {
      color: #888;
    }

    button {
      transition: background-color 0.3s ease, transform 0.2s ease;
    }

    button:hover {
      transform: scale(1.03);
    }
    /*-------- end Reset & Body ---------*/

    /*==========================
        Versi Mobile
    ==========================*/
    #mobile-footer-nav {
      display: none;
      position: fixed;
      bottom: 0;
      left: 0;
      width: 100%;
      background: #ffffff;
      border-top: 1px solid #ddd;
      box-shadow: 0 -2px 5px rgba(0,0,0,0.1);
      z-index: 850;
      
      display: flex;
      justify-content: space-around;
      padding: 5px 0;
    }

    .footer-nav-item {
      display: flex;
      flex-direction: column;
      align-items: center;
      text-decoration: none;
      color: #333;
      font-size: 12px;
    }

    .footer-nav-item img {
      width: 24px;
      height: 24px;
      margin-bottom: 2px;
    }
    /*==========================
        End Versi Mobile
    ==========================*/

    /*--------------- Dark Mode ---------------*/
    body.dark-mode {
      background: #222 !important;
      color: #fff !important;
    }
    body.dark-mode nav,
    body.dark-mode footer,
    body.dark-mode .modal-content,
    body.dark-mode #full-screen-panel,
    body.dark-mode #product-detail-panel,
    body.dark-mode #cart-panel,
    body.dark-mode #checkout-panel,
    body.dark-mode #account-panel {
      background: #333 !important;
      color: #fff !important;
    }
    body.dark-mode footer a {
      color: #fff !important;
    }
    body.dark-mode .nav-search input {
      background: #444 !important;
      color: #fff !important;
      border: 1px solid #666;
    }
    body.dark-mode .nav-search {
        background: #333;
    }
    body.dark-mode .nav-search::before {
        content: url('https://img.icons8.com/ios-glyphs/20/cccccc/search--v1.png');
    }
    body.dark-mode .nav-search input[type="text"] {
        color: #eee;
    }
    body.dark-mode .nav-search input[type="text"]::placeholder {
        color: #888;
    }
    body.dark-mode .nav-link {
      color: #fff !important;
    }
    body.dark-mode .profile-dropdown {
      background: #444 !important;
    }
    body.dark-mode .profile-dropdown a {
      color: #fff !important;
    }
    body.dark-mode .profile-dropdown-header {
      border-bottom: 1px solid #666 !important;
    }
    body.dark-mode .product-card {
      background: #444 !important;
    }
    body.dark-mode .product-info,
    body.dark-mode .product-title,
    body.dark-mode .product-price,
    body.dark-mode .add-to-cart,
    body.dark-mode .pd-title,
    body.dark-mode .pd-price,
    body.dark-mode .pd-desc,
    body.dark-mode .cart-item-info h4,
    body.dark-mode .cart-item-info p,
    body.dark-mode #account-panel-content {
      color: #fff !important;
    }
    body.dark-mode .product-card img {
      opacity: 0.9;
    }
    body.dark-mode .cart-item {
      border-bottom: 1px solid #666 !important;
    }
    body.dark-mode .cart-item-actions button {
      background: #c82333 !important;
    }
    body.dark-mode .pd-buy {
      background: #28a745 !important;
    }
    body.dark-mode .pd-add {
      background: #007bff !important;
    }
    body.dark-mode #cart-panel-header button,
    body.dark-mode #cart-panel-footer button,
    body.dark-mode #full-screen-header button,
    body.dark-mode #product-detail-panel .pd-header button,
    body.dark-mode #checkout-header button,
    body.dark-mode #account-panel-header button {
      background: #555 !important;
      color: #fff !important;
    }
    body.dark-mode #checkout-content {
      background: #333 !important;
      color: #fff !important;
    }
    body.dark-mode #mobile-footer-nav {
      background: #333 !important;
      border-top: 1px solid #666;
    }
    body.dark-mode .footer-nav-item {
      color: #fff !important;
    }
    body.dark-mode .footer-nav-item img {
      filter: invert(1); /* Trik cepat untuk membuat ikon hitam jadi putih */
    }
    /*--------------- end Dark Mode ---------------*/

    /*--------------- Backgrounds & Overlays ---------------*/
    #background-animation {
      position: fixed;
      top: 0; left: 0;
      width: 100%; height: 100%;
      background: linear-gradient(45deg, #ff9a9e, #fad0c4);
      background-size: 400% 400%;
      animation: gradientAnimation 15s ease infinite;
      z-index: -2;
    }

    @keyframes gradientAnimation {
      0%   { background-position: 0% 50%; }
      50%  { background-position: 100% 50%; }
      100% { background-position: 0% 50%; }
    }

    #transparent-overlay {
      position: fixed;
      top: 0; left: 0;
      width: 100%; height: 100%;
      background: rgba(255, 255, 255, 0.8);
      z-index: -1;
      transition: background 0.3s;
    }

    #transition-overlay {
      position: fixed;
      top: 0;
      left: 0;
      width: 100%;
      height: 100%;
      background: radial-gradient(circle, rgba(255, 255, 255, 0.8) 0%, rgba(0, 0, 0, 0.9) 100%);
      z-index: 1200;
      opacity: 0;
      pointer-events: none;
      transform: scale(0);
      transition: opacity 0.5s ease, transform 0s linear 0.5s;
    }

    #transition-overlay.active {
      opacity: 1;
      transform: scale(1);
      transition: opacity 0.5s ease, transform 0.5s ease;
    }
    /*--------- end Backgrounds & Overlays ---------*/

    /*======================== END GLOBAL & BASE STYLES ========================*/


    /*========================== INTRO SCENE ==========================*/

    /*--------- Splash Screen ---------*/
    #splash-screen {
      position: fixed;
      top: 0; left: 0;
      width: 100%;
      height: 100%;
      background: #000;
      display: flex;
      flex-direction: column;
      justify-content: center;
      align-items: center;
      z-index: 1200;
      opacity: 1;
      transition: opacity 1s ease;
    }

    #development-text {
      color: #fff;
      font-size: 24px;
      text-align: center;
      margin-top: 10px;
    }
    
    .splash-text {
      color: #fff;
      font-size: 24px;
      font-weight: bold;
      text-align: center;
      margin: 0 20px;
    }

    @media (max-width: 768px) {
      .splash-text {
        font-size: 18px;
        line-height: 1.3;
      }
    }
    
    @keyframes splashTextFadeOut {
      to {
        opacity: 0;
      }
    }
    /*--------- end Splash Screen ---------*/

    /*---------------------------------- Login Modal ------------------------------------*/
    #login-modal {
      position: fixed;
      top: 0; left: 0;
      width: 100%;
      height: 100%;
      background: #000;
      display: none;
      justify-content: center;
      align-items: center;
      overflow: hidden;
      z-index: 1100;
    }

    #login-modal.show {
      display: flex;
    }

    #login-modal.splash-active {
      background: transparent;
    }

    #login-modal.fade-out {
      animation: fadeOutModal 0.5s forwards;
    }

    @keyframes fadeOutModal {
      to {
        opacity: 0;
        visibility: hidden;
      }
    }

    /* Modal Content */
    #login-modal .modal-content {
      background: rgba(0, 0, 0, 0.7);
      border: 1px solid rgba(255, 255, 255, 0.3);
      padding: 20px 30px;
      border-radius: 10px;
      max-width: 400px;
      width: 90%;
      color: #fff;
      text-align: center;
      transform: translateY(-20px);
      opacity: 0;
      animation: fadeInModal 0.6s ease forwards;
    }

    @media (max-width: 768px) {
      #login-modal .modal-content {
        max-width: 90%;
        width: auto;
        margin: 10px;
      }
    }

    @keyframes fadeInModal {
      to {
        transform: translateY(0);
        opacity: 1;
      }
    }

    #login-modal h2 {
      margin-bottom: 10px;
      font-size: 24px;
    }

    #login-modal p {
      font-size: 14px;
      margin-bottom: 15px;
    }

    #login-modal input[type="text"],
    #login-modal input[type="file"] {
      width: 100%;
      padding: 10px;
      margin: 10px 0;
      background: rgba(255,255,255,0.1);
      border: 1px solid rgba(255,255,255,0.3);
      color: #fff;
      border-radius: 5px;
      font-size: 14px;
    }

    #login-modal button {
      border: none;
      border-radius: 5px;
      padding: 10px 15px;
      cursor: pointer;
      font-size: 16px;
      transition: background-color 0.3s ease, transform 0.2s ease;
    }

    #login-modal button:hover {
      transform: scale(1.03);
    }

    .welcome-text {
      font-size: 15px;
      margin-top: 15px;
      opacity: 0;
      animation: fadeInText 1s forwards;
      animation-delay: 0.5s;
    }

    @keyframes fadeInText {
      to { opacity: 1; }
    }

    /* Login Waves */
    .wave-svg {
      position: absolute;
      bottom: 0;
      left: 0;
      width: 100%;
      height: 160px;
      overflow: hidden;
    }

    .wave-svg.center {
      bottom: 50%;
      transform: translateY(50%);
      height: 160px;
    }

    .wave-svg svg {
      width: 400%;
      height: 100%;
    }

    .wave-1 {
      animation: waveMove1 6s ease-in-out infinite;
    }

    .wave-2 {
      animation: waveMove2 8s ease-in-out infinite;
    }

    .wave-svg-item {
      width: 50%;
      height: auto;
    }

    @keyframes waveMove1 {
      0%   { transform: translateX(0); }
      50%  { transform: translateX(-75%); }
      100% { transform: translateX(0); }
    }

    @keyframes waveMove2 {
      0%   { transform: translateX(-25%); }
      50%  { transform: translateX(-50%); }
      100% { transform: translateX(-25%); }
    }
    
    @keyframes waveMove {
      0% { transform: translateX(0); }
      100% { transform: translateX(-50%); }
    }
    
    @media (max-width: 768px) {
      .wave-svg {
        height: 80px;
        bottom: 0;
      }
    }
    /*-------------------------- end Login Modal ------------------------*/

    /*========================== END INTRO SCENE ==========================*/


    /*========================== NAVIGATION ==========================*/

    /*--------------- Navbar ---------------*/
    nav {
      display: flex;
      align-items: center;
      justify-content: space-between;
      background: rgba(255, 255, 255, 0.7);
      padding: 10px 20px;
      position: sticky;
      top: 0;
      z-index: 900;
      backdrop-filter: blur(10px);
      -webkit-backdrop-filter: blur(10px);
      transition: background 0.3s, transform 0.6s ease-out, opacity 0.6s ease-out;
      transform: translateY(-50px);
      opacity: 0;
    }
    
    body.animate-in nav {
      transform: translateY(0);
      opacity: 1;
      transition: all 0.5s ease;
      transition-delay: 0.2s; /* Added from animation block */
    }

    .nav-left {
      display: flex;
      align-items: center;
    }

    .nav-title {
      font-size: 18px;
      font-weight: bold;
      white-space: nowrap;
      cursor: pointer;
    }

    .nav-search {
      flex: 1;
      margin: 0 20px;
      max-width: 450px;
      display: flex;
      align-items: center;
      position: relative;
      background: #f5f5f5;
      border-radius: 25px;
      padding: 8px 15px;
    }

    .nav-search::before {
        content: url('https://img.icons8.com/ios-glyphs/20/999999/search--v1.png');
        margin-right: 8px;
        filter: grayscale(1);
        opacity: 0.7;
    }

    .nav-search input[type="text"] {
      width: 100%;
      flex-grow: 1;
      padding: 0 5px;
      border-radius: 0;
      border: none;
      background: none;
      outline: none;
      font-size: 15px;
    }

    .nav-search input[type="text"]::placeholder {
        color: #999;
    }

    .nav-right {
      display: flex;
      align-items: center;
      gap: 15px;
    }

    .nav-link {
        text-decoration: none;
        color: #333;
        font-size: 14px;
        font-weight: 500;
        white-space: nowrap;
    }

    @media (max-width: 768px) {
      .nav-link {
        display: none;
      }
      .nav-search {
        /* Opsi: Sembunyikan juga pencarian di HP jika terlalu penuh */
        /* display: none; */
      }
      /* Sembunyikan ikon profil di navbar atas */
      .profile-btn,
      .profile-menu,
      #profile-icon {
      display: none !important;
      }
    }

    .dark-mode-toggle {
      cursor: pointer;
    }

    .profile-pic {
      width: 40px;
      height: 40px;
      border-radius: 50%;
      object-fit: cover;
      cursor: pointer;
    }

    .cart-icon {
      position: relative;
      width: 40px;
      height: 40px;
      cursor: pointer;
    }

    .cart-icon img {
      width: 100%;
      height: 100%;
      object-fit: cover;
    }

    .cart-count {
      position: absolute;
      top: 0; right: 0;
      background: red;
      color: #fff;
      border-radius: 50%;
      padding: 2px 5px;
      font-size: 12px;
    }
    /*--------------- end Navbar ---------------*/

    /*--------------- Profile Dropdown ---------------*/
.profile-dropdown {
  display: none;
  position: absolute;
  top: 60px; /* muncul tepat di bawah foto profil navbar */
  right: 20px;
  background: #fff;
  border: 1px solid #ddd;
  border-radius: 10px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.15);
  width: 180px;
  padding: 10px;
  z-index: 9999; /* pastikan muncul di atas navbar */
  flex-direction: column;
}

.profile-dropdown.show {
  display: flex;
  flex-direction: column;
}

.profile-dropdown-header {
  display: flex;
  flex-direction: column;
  align-items: center;
  border-bottom: 1px solid #eee;
  padding-bottom: 8px;
  margin-bottom: 8px;
  gap: 6px;
}

.profile-dropdown-header img {
  width: 60px;
  height: 60px;
  border-radius: 50%;
  object-fit: cover;
  border: 2px solid #ccc;
}

.profile-dropdown-header span {
  font-weight: 600;
  color: #333;
}

.upload-label {
  font-size: 12px;
  color: #6a4ff7;
  cursor: pointer;
  text-decoration: underline;
}

.profile-dropdown a {
  display: block;
  text-align: center;   /* <-- teks di tengah */
  color: #333;
  text-decoration: none;
  padding: 6px 0;
  font-size: 14px;
  transition: color 0.2s ease;
}

.profile-dropdown a:hover {
  color: #6a4ff7;
}


    /*--------- end Profile Dropdown ---------*/

    /*========================== END NAVIGATION ==========================*/


    /*========================== MAIN CONTENT (HOME) ==========================*/

    /*--- Main Layout ---*/
    #main-content {
      padding: 80px 20px 20px;
      max-width: 800px;
      margin: 0 auto;
    }

    .home-section {
      max-width: 400px;
      margin: 0 auto;
      background: #fff;
      padding: 10px;
    }

    .grid, .banner-container {
      transition: opacity 0.5s ease;
    }
    /*--------- end Main Layout ---------*/

    /*--------- Banner Slider ---------*/
   .banner-container {
    width: 100%;
    height: 230px;           /* tinggi default (desktop) */
    overflow: hidden;
    position: relative;
    border-radius: 10px;     
    }

    /* Saat mobile, buat tinggi lebih kecil */
    @media (max-width: 768px) {
    .banner-container {
    height: 160px;         /* 🔧 tinggi banner di HP */
    border-radius: 0;      /* biar rata ke tepi layar */
    }
  }

    .banner {
      display: flex;
      height: 100%;
      transition: transform 0.6s ease-in-out;
    }

    .banner img {
      width: 100%;
      flex-shrink: 0;
      object-fit: cover;
    }

    .banner-buttons {
      position: absolute;
      top: 50%;
      width: 100%;
      display: flex;
      justify-content: space-between;
      transform: translateY(-50%);
    }

    .banner-buttons button {
      background: rgba(0,0,0,0.3);
      border: none;
      color: white;
      font-size: 24px;
      cursor: pointer;
      padding: 8px 12px;
      border-radius: 50%;
    }

    /*--------- end Banner Slider ---------*/

    /*--------- Recommendation Grid ---------*/
    .rekomen {
      margin: 12px 0;
      text-align: center;
    }

    .rekomenTeks {
      padding: 10px;
      font-size: 16px;
      color: #333;
    }

    .grid {
      display: grid;
      grid-template-columns: repeat(2, 1fr);
      /* Default 2 columns */
      gap: 10px;
      padding: 10px 0;
    }

    @media (min-width: 600px) { /* Adjust for larger screens if needed */
      .grid {
        grid-template-columns: repeat(3, 1fr);
        /* 3 columns for wider screens */
      }
    }

    .grid-item {
      background: #fff;
      border-radius: 10px;
      box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
      padding: 10px;
      text-align: center;
      cursor: pointer;
      transition: transform 0.2s, box-shadow 0.2s;
    }

    .grid-item:hover {
      transform: translateY(-5px);
      box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
    }

    .grid-item img {
      width: 50px;
      /* Fixed size for consistency */
      height: 50px;
      /* Fixed size for consistency */
      margin-bottom: 10px;
      object-fit: cover;
      border-radius: 5px;
    }

    .grid-item span {
      font-size: 14px;
      color: #333;
      font-weight: 500;
    }
    /*--------- end Recommendation Grid ---------*/

    /*--------------- Product List & Cards ---------------*/
    .product-list {
      display: flex;
      flex-wrap: wrap;
      gap: 20px;
      justify-content: center;
    }

    .product-card {
      background: #fff;
      border-radius: 10px;
      box-shadow: 0 2px 5px rgba(0,0,0,0.1);
      width: 170px;
      overflow: hidden;
      cursor: pointer;
      transition: transform 0.2s, opacity 0.6s, transform 0.5s ease-out, opacity 0.5s ease-out;
      opacity: 0;
      transform: translateY(20px) scale(0.3); /* Combined transforms */
    }

    .product-card:hover {
      transform: translateY(-5px) scale(1); /* Adjust hover transform */
    }

    .product-card img {
      width: 100%;
      height: 110px;
      object-fit: cover;
    }

    .product-info {
      padding: 10px;
    }

    .product-title {
      font-size: 16px;
      font-weight: bold;
      margin-bottom: 5px;
    }

    .product-price {
      color: green;
      font-weight: bold;
      margin-bottom: 5px;
    }

    .add-to-cart {
      background: #007bff;
      color: #fff;
      padding: 5px;
      text-align: center;
      cursor: pointer;
      border-radius: 5px;
      font-size: 14px;
    }
    /*--------------- end Product List & Cards ---------------*/

    /*========================== END MAIN CONTENT (HOME) ==========================*/


    /*========================== PANELS (Overlays/Modals) ==========================*/

    /*--------------------- Full Screen Panel (Generic) ---------------------*/
    /* (Favorites, History, About) */
    #full-screen-panel {
      position: fixed;
      top: 0; left: 0;
      width: 100%;
      height: 100%;
      background: #fff;
      display: none;
      flex-direction: column;
      z-index: 950;
      opacity: 0;
      transition: opacity 0.3s ease;
    }

    #full-screen-panel.show {
      display: flex;
      opacity: 1;
    }

    #full-screen-header {
      display: flex;
      align-items: center;
      justify-content: space-between;
      padding: 10px 20px;
      background: rgba(0,0,0,0.05);
    }

    #full-screen-header button {
      background: #007bff;
      color: #fff;
      border: none;
      border-radius: 5px;
      padding: 5px 10px;
      cursor: pointer;
    }

    #full-screen-title {
      font-size: 18px;
      font-weight: bold;
    }

    #full-screen-content {
      padding: 20px;
      overflow-y: auto;
      flex: 1;
    }
    /*--------------------- end Full Screen Panel (Generic) ---------------------*/
    
    /*--------- Product Detail Panel ---------*/
    #product-detail-panel {
      position: fixed;
      top: 0; left: 0;
      width: 100%;
      height: 100%;
      background: #fff;
      display: none;
      z-index: 980;
      opacity: 0;
      transition: opacity 0.3s ease;
    }

    #product-detail-panel.show {
      display: block;
      opacity: 1;
    }

    #product-detail-panel .pd-header {
      display: flex;
      align-items: center;
      justify-content: space-between;
      padding: 10px;
      background: rgba(0,0,0,0.05);
    }

    #product-detail-panel .pd-header button {
      background: #007bff;
      color: #fff;
      border: none;
      border-radius: 5px;
      padding: 5px 10px;
      cursor: pointer;
    }

    #product-detail-panel .pd-content {
      padding: 20px;
      overflow-y: auto;
      height: calc(100% - 50px);
    }

    .pd-product-image {
      width: 100%;
      max-width: 300px;
      margin: 0 auto;
      display: block;
      border-radius: 8px;
      object-fit: cover;
    }

    .pd-title {
      font-size: 20px;
      font-weight: bold;
      margin: 10px 0 5px;
      text-align: center;
    }

    .pd-price {
      font-size: 18px;
      color: green;
      font-weight: bold;
      text-align: center;
      margin-bottom: 10px;
    }

    .pd-desc {
      font-size: 14px;
      margin-bottom: 15px;
      text-align: center;
    }

    .pd-actions {
      display: flex;
      justify-content: center;
      gap: 10px;
      flex-wrap: wrap;
    }

    .pd-actions button {
      padding: 8px 12px;
      border: none;
      border-radius: 5px;
      cursor: pointer;
    }

    .pd-buy {
      background: #28a745;
      color: #fff;
    }

    .pd-add {
      background: #007bff;
      color: #fff;
    }

    .pd-fav {
      background: #ff5722;
      color: #fff;
    }
    /*--------- end Product Detail Panel ---------*/

    /*--------- Category Detail Panel ---------*/
    #category-detail-panel .pd-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 10px;
      background: rgba(0,0,0,0.05);
      border-bottom: 1px solid #ddd;
    }

    #category-detail-panel .pd-header h3 {
      margin: 0;
      font-size: 18px;
      font-weight: bold;
    }

    #category-detail-panel .pd-header button {
      background: #007bff;
      color: #fff;
      border: none;
      border-radius: 5px;
      padding: 5px 10px;
      cursor: pointer;
      transition: background 0.3s;
    }

    #category-detail-panel .pd-header button:hover {
      background: #0056b3;
    }
    /*--------- end Category Detail Panel ---------*/

    /*--------- Order Detail Panel (Custom) ---------*/
    #order-detail-panel {
      display: none;
      position: fixed; 
      top: 0; 
      left: 0; 
      width: 100%; 
      height: 100%; 
      background: #fff; 
      z-index: 980; 
      overflow-y: auto;
    }

    #order-detail-panel .pd-header {
      display: flex;
      align-items: center;
      justify-content: space-between;
      padding: 10px;
      background: rgba(0,0,0,0.05);
    }

    #order-detail-title {
      font-size: 18px;
      font-weight: bold;
      text-align: center;
      margin: 0;
      flex: 1;
    }

    #order-detail-panel .pd-header button {
      background: #007bff;
      color: #fff;
      border: none;
      border-radius: 5px;
      padding: 5px 10px;
      cursor: pointer;
    }

    #order-detail-content {
      padding: 20px;
    }

    #order-detail-content img {
      max-width: 300px; 
      border-radius: 8px; 
      display: block;
      margin: 0 auto;
    }

    #order-detail-content .pd-title {
      font-size: 20px;
      font-weight: bold;
      margin: 10px 0 5px;
      text-align: center;
    }

    #order-detail-content .pd-desc {
      font-size: 14px;
      margin-bottom: 15px;
      text-align: center;
    }

    #order-detail-content .price-info, 
    #order-detail-content .quantity-info {
      text-align: center;
      margin: 10px 0;
    }

    #order-detail-content button {
      display: block;
      margin: 0 auto;
      background: #28a745;
      color: #fff;
      border: none;
      padding: 10px 15px;
      border-radius: 5px;
      cursor: pointer;
    }

    #order-detail-content button:hover {
      background: #218838;
    }
    /*--------- end Order Detail Panel (Custom) ---------*/

    /*--------- Cart Panel ---------*/
    #cart-panel {
      position: fixed;
      bottom: -100%;
      left: 0;
      width: 100%;
      height: 70%;
      background: #fff;
      border-top-left-radius: 15px;
      border-top-right-radius: 15px;
      box-shadow: 0 -2px 10px rgba(0,0,0,0.3);
      transition: bottom 0.3s ease-in-out;
      z-index: 990;
      display: flex;
      flex-direction: column;
    }

    #cart-panel-header {
      display: flex;
      align-items: center;
      justify-content: space-between;
      padding: 10px 20px;
      border-bottom: 1px solid #ddd;
    }

    #cart-panel-header button {
      background: #007bff;
      color: #fff;
      border: none;
      border-radius: 5px;
      padding: 5px 10px;
      cursor: pointer;
    }

    #cart-panel-content {
      flex: 1;
      overflow-y: auto;
      padding: 10px;
    }

    .cart-item {
      display: flex;
      align-items: center;
      margin-bottom: 10px;
      border-bottom: 1px solid #eee;
      padding-bottom: 10px;
    }

    .cart-item img {
      width: 60px;
      height: 60px;
      object-fit: cover;
      border-radius: 5px;
      margin-right: 10px;
    }

    .cart-item-info h4 {
      font-size: 16px;
      margin-bottom: 5px;
    }

    .cart-item-info p {
      margin-bottom: 5px;
      color: green;
      font-weight: bold;
    }

    .cart-item-actions {
      margin-left: 10px;
    }

    .cart-item-actions button {
      background: #dc3545;
      color: #fff;
      border: none;
      border-radius: 5px;
      padding: 5px 8px;
      cursor: pointer;
    }

    #cart-panel-footer {
      border-top: 1px solid #ddd;
      padding: 10px 20px;
      display: flex;
      justify-content: space-between;
      align-items: center;
    }

    #cart-panel-footer button {
      background: #28a745;
      color: #fff;
      border: none;
      border-radius: 5px;
      padding: 8px 12px;
      cursor: pointer;
    }
    /*--------- end Cart Panel ---------*/

    /*--------- Checkout Panel ---------*/
    #checkout-panel {
      position: fixed;
      top: 0;
      left: 0;
      width: 100%;
      height: 100%;
      background: #fff;
      z-index: 995;
      display: none;
      opacity: 0;
      transition: opacity 0.3s ease;
      overflow-y: auto;
    }

    #checkout-panel.show {
      display: flex;
      flex-direction: column;
      opacity: 1;
    }

    #checkout-header {
      display: flex;
      align-items: center;
      justify-content: space-between;
      padding: 15px;
      background: #f8f8f8;
      border-bottom: 1px solid #ddd;
      margin-bottom: 20px;
    }

    #checkout-header button {
      background: #007bff;
      color: #fff;
      border: none;
      border-radius: 5px;
      padding: 5px 10px;
      cursor: pointer;
    }

    #checkout-header h3 {
      font-size: 20px;
      font-weight: bold;
      margin: 0;
    }

    #checkout-content {
      padding: 20px;
      flex: 1;
      overflow-y: auto;
    }

    #checkout-items {
      flex: 1;
    }

    .checkout-item {
      display: flex;
      align-items: center;
      margin-bottom: 15px;
      padding: 10px;
      border: 1px solid #ddd;
      border-radius: 5px;
      background: #fafafa;
    }

    .checkout-item img {
      width: 60px;
      height: 60px;
      object-fit: cover;
      border-radius: 5px;
      margin-right: 15px;
    }

    .checkout-item-info {
      flex: 1;
    }

    .checkout-item-info h4 {
      margin: 0 0 5px 0;
      font-size: 16px;
      font-weight: bold;
    }

    .checkout-item-info p {
      margin: 0;
      font-size: 14px;
      color: #333;
    }

    .checkout-total {
      margin-top: 20px;
      font-size: 18px;
      font-weight: bold;
      text-align: right;
    }

    #checkout-panel button {
      padding: 10px 20px;
      border: none;
      border-radius: 5px;
      background: #28a745;
      color: #fff;
      font-size: 16px;
      cursor: pointer;
      transition: background-color 0.3s ease;
      align-self: center;
      margin-top: 20px;
    }

    #checkout-panel button:hover {
      background: #218838;
    }
    /*--------- end Checkout Panel ---------*/

    /*--------- Account Panel ---------*/
    #account-panel {
      position: fixed;
      top: 0; left: 0;
      width: 100%;
      height: 100%;
      background: #fff;
      display: none;
      z-index: 997;
      opacity: 0;
      transition: opacity 0.3s ease;
      flex-direction: column;
    }

    #account-panel.show {
      display: flex;
      opacity: 1;
    }

    #account-panel-header {
      display: flex;
      align-items: center;
      justify-content: space-between;
      padding: 10px 20px;
      background: rgba(0,0,0,0.05);
    }

    #account-panel-header button {
      background: #007bff;
      color: #fff;
      border: none;
      border-radius: 5px;
      padding: 5px 10px;
      cursor: pointer;
    }

    #account-panel-content {
      padding: 20px;
      flex: 1;
      overflow-y: auto;
    }

    .account-field {
      margin-bottom: 10px;
    }

    .account-field label {
      display: block;
      font-weight: bold;
      margin-bottom: 5px;
    }

    .account-field input {
      width: 100%;
      padding: 8px;
      border: 1px solid #ccc;
      border-radius: 5px;
    }

    .account-actions {
      display: flex;
      gap: 10px;
      margin-top: 20px;
    }
    /*--------- end Account Panel ---------*/

    /*========================== END PANELS ==========================*/


    /*========================== ANIMATIONS ==========================*/

    /*--------- Page Entrance Animations ---------*/
    /* (nav, product-card, footer) */
    /* Nav animation is combined in the nav section */
    
    body.animate-in .product-card {
      transform: scale(1) translateY(0);
      opacity: 1;
    }
    
    body.animate-in .product-card:nth-child(1) { transition-delay: 0.6s; }
    body.animate-in .product-card:nth-child(2) { transition-delay: 0.7s; }
    body.animate-in .product-card:nth-child(3) { transition-delay: 0.8s; }
    body.animate-in .product-card:nth-child(4) { transition-delay: 0.9s; }
    body.animate-in .product-card:nth-child(5) { transition-delay: 1s; }

    body.animate-in footer a {
      transform: translateY(0);
      opacity: 1;
    }
    /*--------- end Page Entrance Animations ---------*/

    /*========================== END ANIMATIONS ==========================*/
  </style>

</head>
<body>
  <div id="splash-screen">
    <div class="splash-text">Aplikasi web Toko online Swadesa, dari Kelompok yang beranggotakan</div>
    <div id="development-text" style="display: none;">
      Perhatian !! Proyek aplikasi web ini hanya sebatas tahap konsep dan tidak sepenuhnya mengindikasikan penampakan final aplikasi.
      (Diganti anggota Kelompok)
    </div>
  </div>
  <div id="background-animation"></div>
  <div id="transparent-overlay"></div>

  <audio id="concept-audio">
    <source src="./ps3.mp3" type="audio/mpeg" />
  </audio>
  
  <div id="store-text" style="position: fixed; top: 50%; right: 10%; transform: translateY(-50%); opacity: 0; font-size: 24px; color: #fff; z-index: 1300;">
    Swadesa online web
  </div>  

  <div id="login-modal">
    <div class="wave-svg">
      <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1600 256" preserveAspectRatio="none">
        <defs>
          <linearGradient id="a" x1="50%" x2="50%" y1="-10.959%" y2="100%">
            <stop stop-color="#fff" stop-opacity="0" offset="0%"/>
            <stop stop-color="#fff" stop-opacity=".1" offset="100%"/>
          </linearGradient>
        </defs>
        <path class="wave-1" fill="url(#a)" fill-rule="evenodd"
              d="M.005 121C311 121 409.898-.25 811 0c400 0 500 121 789 121v77H0s.005-48 .005-77z"
              transform="matrix(-1 0 0 1 1600 0)"/>
        <path class="wave-2" fill="url(#a)" fill-rule="evenodd" opacity="0.7"
              d="M0 150C300 130 450 50 800 70c350 20 500 100 800 80v106H0z"/>
      </svg>
    </div>

    <div class="modal-content" style="display: none;">
      <h2>Swalayan Desa</h2>
      <img Src = "Logo.jpg">
      <input type="text" id="user-name" placeholder="Username" required />
      <input type="password" id="user-password" placeholder="Password" required />
      <p style="text-align: right;"><a href="Sandi.html" id="forgot-password" aria-label="Lupa kata sandi">lupa kata sandi?</a></p>
      <p>Belum punya akun? <a href="Register.html" id="create-account" aria-label="Buat akun">Buat akun</a></p>
      <button style="margin-bottom: 10px;" onclick="startSimulation()">Mulai</button>
    </div>
  </div>

  <audio id="bgm" loop>
    <source src="./bgm.mp3" type="audio/mpeg">
  </audio>
  
  <nav>
    <div class="nav-left">
          <div class="nav-title" onclick="goHome()">Swadesa</div>
          </div>
        
        <div class="nav-search">
          <input type="text" id="search-input" placeholder="Cari produk..." />
        </div>

        <div class="nav-right">
          <a href="#" class="nav-link" onclick="openFavorites()">Favorit</a>
          <a href="#" class="nav-link" onclick="openHistory()">Riwayat</a>
          <a href="#" class="nav-link" onclick="openFullPanel('Tentang','<p>Aplikasi ini dibuat sebagai gambaran bagimana sistem belanja kebutuhan bisa dilakukan secara online. Terkusus untuk di wilayah desa nya itu sendiri, ini bisa menjadi opsi untuk bisa melakukan pesanan secara online tanpa harus pergi ke toko langsung. Ini bisa jadi sistem yang mungkin terkesan baru di desa Pejogol</p>')">Tentang</a>
          
          <div class="dark-mode-toggle" onclick="toggleDarkMode()">
            <img
              src="https://img.icons8.com/ios-filled/24/000000/moon-symbol.png"
              alt="Dark Mode"
              id="dark-mode-icon"
            />
          </div>
          <div class="cart-icon" onclick="openCartPanel()">
            <img
              src="https://images.tokopedia.net/img/iEWsxH/2025/2/17/dffe9752-aa5e-463c-91d0-21bd19eb8a8b.png?ect=4g"
              alt="Keranjang"
            />
            <div class="cart-count" id="cart-count">0</div>
          </div>
          <img
            src=""
            alt="Profil"
            id="nav-profile-pic"
        
        class="profile-pic"
            onclick="toggleProfileDropdown()"
          />
      <div class="profile-dropdown" id="profile-dropdown">
        <div class="profile-dropdown-header">
          <!-- Foto Profil -->
          <img id="dropdown-profile-pic" src="https://via.placeholder.com/60" alt="Profile" />

          <!-- Nama Pengguna -->
          <span id="dropdown-profile-name">Nama Pengguna</span>

          <!-- Tombol Ganti Foto -->
          <label for="upload-profile-pic" class="upload-label">Ganti Foto</label>
          <input type="file" id="upload-profile-pic" accept="image/*" hidden />
        </div>

        <a href="#" onclick="openAccount()">Akun Saya</a>
        <a href="#" onclick="logout()">Log Out</a>
      </div>
    </div>
  </nav>

  <div id="main-content">
  <div class="banner-container">
  <div class="banner" id="banner">
    <img src="./aset/1.jpg" alt="Banner 1">
    <img src="./aset/2.jpg" alt="Banner 2">
    <img src="./aset/3.jpg" alt="Banner 3">
    <img src="./aset/4.jpg" alt="Banner 4">
  </div>
  <div class="banner-buttons">
    <button id="prevBanner" class="banner-btn">
      <img src="https://img.icons8.com/ios-glyphs/40/ffffff/chevron-left.png" alt="Prev">
    </button>
    <button id="nextBanner" class="banner-btn">
      <img src="https://img.icons8.com/ios-glyphs/40/ffffff/chevron-right.png" alt="Next">
    </button>
  </div>
  </div>
  </div>

  <div class="rekomen">
    <div class="rekomenTeks">Rekomendasi kebutuhan sehari-hari</div>
  </div>

  <div class="grid" id="recommendation-grid">
    </div>
  
  <div id="order-detail-panel" class="pd-panel" style="display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: #fff; z-index: 980; overflow-y: auto;">
    <div class="pd-header">
      <h3 id="order-detail-title" style="margin:0;">Detail Pesanan</h3>
      <button onclick="closeOrderDetailPanel()">Kembali</button>
    </div>
    <div class="pd-content" id="order-detail-content"></div>
  </div>
  
  <div id="category-detail-panel" class="pd-panel" style="display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: #fff; z-index: 980; overflow-y: auto;">
    <div class="pd-header">
      <h3 id="category-detail-title" style="margin:0;"></h3>
      <button onclick="closeCategoryDetailPanel()">Kembali</button>
    </div>
    <div class="pd-content" id="category-detail-content" style="display: flex; flex-wrap: wrap; gap: 10px; justify-content: center; padding: 10px;"></div>
  </div>

  <div class="product-list" id="product-list">
    </div>
</div>

  <div id="full-screen-panel">
    <div id="full-screen-header">
      <button onclick="closeFullPanel()">Kembali</button>
      <h2 id="full-screen-title"></h2>
      <div style="width: 40px;"></div> </div>
    <div id="full-screen-content"></div>
  </div>

  <div id="product-detail-panel">
    <div class="pd-header">
      <h3 style="margin:0;">Detail Produk</h3>
      <button onclick="closeProductDetail()">Kembali</button>
    </div>
    <div class="pd-content" id="product-detail-content"></div>
  </div>

  <div id="cart-panel">
    <div id="cart-panel-header">
      <h3 style="margin:0;">Keranjang Belanja</h3>
      <button onclick="closeCartPanel()">Kembali</button>
    </div>
    <div id="cart-panel-content"></div>
    <div id="cart-panel-footer">
      <span id="cart-total"></span>
      <button onclick="goCheckout()">Checkout</button>
    </div>
  </div>

  <div id="checkout-panel">
    <div id="checkout-header">
      <h3 style="margin:0;">Konfirmasi Pesanan</h3>
      <button onclick="closeCheckoutPanel()">Kembali</button>
    </div>
    <div id="checkout-content">
      <div id="checkout-items"></div>
      <button
        style="margin-top:20px;background:#28a745;color:#fff;border:none;padding:10px;border-radius:5px;cursor:pointer;"
        onclick="confirmOrder()"
      >
        Konfirmasi Pesanan
      </button>
    </div>
  </div>

  <div id="account-panel">
    <div id="account-panel-header">
      <h3 style="margin:0;">Akun Saya</h3>
      <button onclick="closeAccountPanel()">Kembali</button>
    </div>
    <div id="account-panel-content">
      <div class="account-field">
        <label for="account-name">Nama</label>
        <input type="text" id="account-name" disabled />
      </div>
      <div class="account-field">
        <label for="account-address">Alamat</label>
        <input type="text" id="account-address" disabled />
      </div>
      <div class="account-field">
        <label for="account-phone">Nomor Kontak</label>
        <input type="text" id="account-phone" disabled />
      </div>
      <div class="account-actions">
        <button id="account-edit-btn" onclick="editAccount()">Edit</button>
        <button id="account-save-btn" style="display:none;" onclick="saveAccount()">Simpan</button>
      </div>
    </div>
  </div>
<script>
    /*==========================
        CONFIG & DEBUGGING
    ==========================*/
    
    /*--- Dev Mode & Logging ---*/
    // --!! PENGATURAN MODE PENGEMBANGAN !!--
    // Setel keduanya ke true untuk melewati splash dan lansung ke login
    // Setel keduanya false untuk mode produksi normal
    // setel Dev mode ke true dan dev fokus login ke false untuk langsung ke main content
    const DEV_MODE = true;
    const DEV_FOCUS_LOGIN = true;

    // Fungsi logging kustom yang hanya aktif dalam DEV_MODE
    function debugLog(...args) {
      if (DEV_MODE) {
        console.log(...args);
      }
    }

    /*==========================
        GLOBAL STATE & DATA
    ==========================*/

    /*--- App State ---*/
    let user = { name: '', photo: '', address: '', phone: '' };
    let cart = [];
    let transactions = [];
    let isLoggedIn = false;
    let darkMode = false;
    let favorites = [];
    let products = [];
    let categoryOptions = {};
    
    /*--- State for Order Panel ---*/
    let currentOrderType = '';
    let currentCategoryProduct = null;
    let currentUnitPrice = 0;
    let currentOrderIsBase = true;

    /*--- Static Data (Recommendations) ---*/
    const recommendationGridItems = [
      { imgSrc: './aset/beras.webp', text: 'Beras', actionType: 'orderDetail', actionValue: 'beras', isBase: true, altText: 'Beras' },
      { imgSrc: './aset/Sayur.webp', text: 'Sayuran', actionType: 'categoryDetail', actionValue: 'sayuran', altText: 'Sayuran' },
      { imgSrc: './aset/buah.webp', text: 'Buah', actionType: 'categoryDetail', actionValue: 'buah', altText: 'Buah' },
      { imgSrc: './aset/endog.webp', text: 'Telur', actionType: 'orderDetail', actionValue: 'telur', isBase: true, altText: 'Telur' },
      { imgSrc: './aset/lenga.webp', text: 'Minyak Goreng', actionType: 'orderDetail', actionValue: 'minyak', isBase: true, altText: 'Minyak Goreng' },
      { imgSrc: './aset/gas.jpg', text: 'Gas Elpiji', actionType: 'orderDetail', actionValue: 'gas', isBase: true, altText: 'Gas Elpiji' },
    ];
    // Data pendukung untuk item rekomendasi dasar
    const productPrices = { beras: 10000, telur: 2000, minyak: 15000, gas: 19500 };
    const productUnits = { beras: "kg", telur: "buah", minyak: "liter", gas: "tabung" };
    const productImages = { beras: "./aset/beras.webp", telur: "./aset/endog.webp", minyak: "./aset/lenga.webp", gas: "./aset/gas.jpg" };
    const productTitles = { beras: "Beras", telur: "Telur", minyak: "Minyak Goreng", gas: "Gas Elpiji" };
    const productDescriptions = { beras: "Pesan beras per kilogram.", telur: "Pesan telur per buah.", minyak: "Pesan minyak goreng per liter.", gas: "Pesan gas elpiji per tabung."};
    
    // -------------------------------
    // INITIALIZATION (ENTRY POINT)
    // -------------------------------
    /*--- Window OnLoad (Main) ---*/
    window.onload = async function() {
        debugLog("window.onload dimulai");
        renderRecommendationGrid(); // Render grid rekomendasi (data statis)

        // Cek dark mode
        if (localStorage.getItem('darkMode') === 'true') {
            darkMode = true;
            document.body.classList.add('dark-mode');
            const darkModeIcon = document.getElementById('dark-mode-icon');
            if (darkModeIcon) darkModeIcon.src = "https://img.icons8.com/ios-filled/24/ffffff/sun--v1.png";
        }

        // Muat favorit & transaksi dari localStorage
        try {
            favorites = JSON.parse(localStorage.getItem('favorites') || '[]');
        } catch (e) {
            console.error("Error parsing favorites:", e);
            favorites = [];
        }

        try {
            let transData = localStorage.getItem('transactions');
            if (transData) {
                let tempTransactions = JSON.parse(transData);
                tempTransactions.forEach(tx => { // Migrasi data jika perlu
                    if (tx.items && Array.isArray(tx.items)) {
                        tx.items.forEach(item => {
                            if (item.price && !item.unitPrice) {
                                item.unitPrice = item.price;
                                delete item.price;
                            }
                        });
                    }
                });
                localStorage.setItem('transactions', JSON.stringify(tempTransactions));
                transactions = tempTransactions;
            } else {
                transactions = [];
            }
        } catch (e) {
            console.error("Error parsing transactions:", e);
            transactions = [];
        }

        try {
            debugLog("Memanggil fetch untuk semua data awal...");
            // Menggunakan Promise.allSettled untuk menunggu semua proses selesai, baik sukses maupun gagal
            const results = await Promise.allSettled([
                fetchProductsFromServer(),
                fetchCategoriesFromServer()
            ]);
            
            // Cek hasil untuk data produk (indeks 0)
            if (results[0].status === 'fulfilled') {
                products = results[0].value || [];
                renderProducts(products); // Langsung render produk jika berhasil
            } else {
                console.error("Gagal memuat data produk:", results[0].reason);
                const productListEl = document.getElementById('product-list');
                if (productListEl) {
                    productListEl.innerHTML = '<p style="text-align:center; color:red;">Gagal memuat produk.</p>';
                }
            }

            // Cek hasil untuk data kategori (indeks 1)
            if (results[1].status === 'fulfilled') {
                categoryOptions = results[1].value || {};
            } else {
                console.error("Gagal memuat data kategori:", results[1].reason);
            }

        } catch (error) {
            console.error("Terjadi error tak terduga saat inisialisasi:", error);
        }

        // ---!! LOGIKA DEV_MODE VS PRODUKSI !!---
        if (DEV_MODE) {
          // --- MODE PENGEMBANGAN ---
          
          // 1. Selalu hapus splash screen saat mode pengembangan
          document.getElementById('splash-screen')?.remove();
          
          if (DEV_FOCUS_LOGIN) {
            // --- Skenario 1: FOKUS PADA UI LOGIN ---
            debugLog("DEV_MODE: Aktif. Fokus pada UI Login.");
            // Langsung tampilkan modal login
            const loginModal = document.getElementById('login-modal');
            if (loginModal) {
                loginModal.classList.add('show');
                // Hapus style 'display: none' pada konten modal
                document.querySelector('#login-modal .modal-content')?.removeAttribute('style');
            }

          } else {
            // --- Skenario 2: FOKUS PADA MAIN CONTENT (Lewati Login) ---
            debugLog("DEV_MODE: Aktif. Melewati splash screen dan login.");
            // Hapus modal login
            document.getElementById('login-modal')?.remove();
            // Tampilkan konten utama
            document.body.classList.add('animate-in');
            // Simulasikan login sebagai 'Dev User'
            isLoggedIn = true;
            user = { name: 'Alya suka Rafi', photo: 'https://i.pinimg.com/736x/ac/b0/7c/acb07c22209bbcfc44417c447b0aef41.jpg', address: 'Jl. Percobaan 123', phone: '08123456789' };
            // Atur UI profil
            const navProfilePic = document.getElementById('nav-profile-pic');
            const dropdownProfilePic = document.getElementById('dropdown-profile-pic');
            const dropdownProfileName = document.getElementById('dropdown-profile-name');
            if (navProfilePic) navProfilePic.src = user.photo;
            if (dropdownProfilePic) dropdownProfilePic.src = user.photo;
            if (dropdownProfileName) dropdownProfileName.innerText = user.name;
          }
      } else {
            // --- MODE PRODUKSI (Logika Asli) ---
            playConceptAudio(); // Mainkan audio konsep jika ada

            // Cek status login dari localStorage
            if (localStorage.getItem('isLoggedIn') === 'true') {
                isLoggedIn = true;
                user.name = localStorage.getItem('userName') || '';
                user.photo = localStorage.getItem('userPhoto') || 'https://via.placeholder.com/40';
                user.address = localStorage.getItem('userAddress') || '';
                user.phone = localStorage.getItem('userPhone') || '';
                
                const navProfilePic = document.getElementById('nav-profile-pic');
                const dropdownProfilePic = document.getElementById('dropdown-profile-pic');
                const dropdownProfileName = document.getElementById('dropdown-profile-name');
                if (navProfilePic) navProfilePic.src = user.photo;
                if (dropdownProfilePic) dropdownProfilePic.src = user.photo;
                if (dropdownProfileName) dropdownProfileName.innerText = user.name;

                document.getElementById('login-modal')?.classList.remove('show');
            } else {
                document.getElementById('login-modal')?.classList.add('show');
            }

            // Logika Splash Screen & Animasi Masuk
            if (isLoggedIn || !document.getElementById('login-modal')?.classList.contains('show')) {
                document.body.classList.add('animate-in');
            }

            // Splash Screen Animation Logic
            const splashScreen = document.getElementById('splash-screen');
            if (splashScreen) {
                setTimeout(() => {
                    const splashText = splashScreen.querySelector('.splash-text');
                    if (splashText) {
                        splashText.style.transition = 'opacity 1s ease';
                        splashText.style.opacity = 0;
                        setTimeout(() => {
                            splashText.style.display = 'none';
                            const devText = splashScreen.querySelector('#development-text');
                            if (devText) {
                                devText.style.display = 'block';
                                devText.style.opacity = 0;
                                devText.style.transition = 'opacity 1s ease';
                                void devText.offsetWidth; // Reflow
                                devText.style.opacity = 1;
                            }
                            setTimeout(() => {
                                splashScreen.style.transition = 'opacity 1.6s ease';
                                splashScreen.style.opacity = 0;
                                setTimeout(() => {
                                    splashScreen.style.display = 'none';
                                    if (!isLoggedIn) {
                                        const storeText = document.getElementById('store-text');
                                        if (storeText) {
                                            storeText.style.display = 'block';
                                            storeText.style.transition = 'opacity 1.2s ease';
                                            storeText.style.opacity = 1;
                                            setTimeout(() => {
                                                storeText.style.opacity = 0;
                                                setTimeout(() => {
                                                    storeText.style.display = 'none';
                                                    document.querySelector('#login-modal .modal-content')?.removeAttribute('style');
                                                }, 1000);
                                            }, 3200);
                                        } else {
                                            document.querySelector('#login-modal .modal-content')?.removeAttribute('style');
                                        }
                                    }
                                }, 1000);
                            }, 6400);
                        }, 1000);
                    } else {
                        setTimeout(() => {
                            splashScreen.style.transition = 'opacity 1.6s ease';
                            splashScreen.style.opacity = 0;
                            setTimeout(() => {
                                splashScreen.style.display = 'none';
                            }, 1600);
                        }, 2000);
                    }
                }, 2000);
            } else {
                console.warn("Splash screen element tidak ditemukan.");
                if (!isLoggedIn) {
                    document.querySelector('#login-modal .modal-content')?.removeAttribute('style');
                }
            }
        }

        // --- AKHIR LOGIKA DEV_MODE ---
        debugLog("window.onload selesai");
    };


    // -------------------------------
    // Fungsi Fetch Produk dari Server
    // -------------------------------
    /*--- Fetch Products ---*/
    async function fetchProductsFromServer() {
      try {
        debugLog("Mencoba mengambil produk dari server: api/get_products.jsp");
        const response = await fetch('api/get_products.jsp');
        debugLog("Status Respons Server:", response.status, response.statusText);
        if (!response.ok) {
          const errorText = await response.text();
          console.error("Teks Error dari Server (jika ada):", errorText);
          throw new Error(`Gagal mengambil data produk: ${response.status} ${response.statusText}. Detail server: ${errorText.substring(0, 200)}...`);
        }

        const contentType = response.headers.get("content-type");
        debugLog("Content-Type Respons:", contentType);
        if (!contentType || !contentType.includes("application/json")) {
          const responseText = await response.text();
          console.warn("Respons yang diterima BUKAN JSON. Teks Respons aktual:", responseText);
          // Coba parsing secara manual jika ada karakter aneh di awal/akhir
          let cleanedText = responseText.trim();
          // Hapus BOM (Byte Order Mark) jika ada
          if (cleanedText.charCodeAt(0) === 0xFEFF) {
            cleanedText = cleanedText.substring(1);
          }
          try {
            const productsDataManual = JSON.parse(cleanedText);
            debugLog("Data Produk Sukses diterima (JSON - setelah cleaning):", productsDataManual);
              return productsDataManual;
          } catch (parseError) {
                console.error("Gagal parsing JSON bahkan setelah cleaning:", parseError);
                throw new Error(`Respons yang diterima bukan JSON valid. Konten aktual (setelah cleaning): ${cleanedText.substring(0, 200)}...`);
          }
        }

        const productsData = await response.json();
        debugLog("Data Produk Sukses diterima (JSON):", productsData);
        return productsData;
      } catch (error) {
          console.error("Error detail di dalam fetchProductsFromServer:", error);
          const productListEl = document.getElementById('product-list');
          if (productListEl) {
            productListEl.innerHTML = '<p style="text-align:center; color:red;">Maaf, gagal memuat produk.Silakan periksa konsol untuk detail.</p>';
          }
          return []; // Kembalikan array kosong jika terjadi error
        }
    }

    /*--- Fetch Categories ---*/
    async function fetchCategoriesFromServer() {
      try {
        const response = await fetch('api/get_categories.jsp');
        const responseData = await response.json();
        
        if (!response.ok || responseData.status === 'error') {
          const errorMessage = responseData.message || `HTTP error! status: ${response.status}`;
          throw new Error(errorMessage);
        }

        return responseData.data;
      } catch (error) {
        console.error("Gagal memuat data kategori:", error);
        return {};
      }
    }

    // -------------------------------
    // CORE APP LOGIC
    // -------------------------------
    /*--- Login / Auth ---*/
    function startSimulation() {
  const bgm = document.getElementById('bgm');
  const nameInputEl = document.getElementById('user-name');

  if (!nameInputEl) {
    console.error("Elemen input nama tidak ditemukan.");
    return;
  }

  const nameInput = nameInputEl.value.trim();

  if (nameInput === '') {
    showNotification('Nama harus diisi!', 'error');
    return;
  }

  user.name = nameInput;
  user.photo = 'https://via.placeholder.com/40'; // default foto profil

  // Jalankan animasi masuk
  setTimeout(afterLoginActions, 500);
}

function afterLoginActions() { 
  isLoggedIn = true;
  localStorage.setItem('isLoggedIn', 'true');
  localStorage.setItem('userName', user.name);
  localStorage.setItem('userPhoto', user.photo);

  const navProfilePic = document.getElementById('nav-profile-pic');
  const dropdownProfilePic = document.getElementById('dropdown-profile-pic');
  const dropdownProfileName = document.getElementById('dropdown-profile-name');

  if (navProfilePic) navProfilePic.src = user.photo;
  if (dropdownProfilePic) dropdownProfilePic.src = user.photo;
  if (dropdownProfileName) dropdownProfileName.innerText = user.name;

  const loginModal = document.getElementById('login-modal');
  if (loginModal) {
    loginModal.classList.add('fade-out');
    setTimeout(() => {
      loginModal.classList.remove('show');
      loginModal.classList.remove('fade-out');
      document.body.classList.add('animate-in'); // animasi masuk setelah login
    }, 500);
  } else {
    document.body.classList.add('animate-in');
  }
}
  const uploadInput = document.getElementById('upload-profile-pic');
  const profilePic = document.getElementById('dropdown-profile-pic');

  if (uploadInput && profilePic) {
    uploadInput.addEventListener('change', (e) => {
      const file = e.target.files[0];
      if (file) {
        const reader = new FileReader();
        reader.onload = (event) => {
          const newPhoto = event.target.result;
          profilePic.src = newPhoto;

          // Simpan ke localStorage agar foto tetap ada setelah refresh
          localStorage.setItem('userPhoto', newPhoto);

          // Jika kamu punya elemen foto di navbar atas
          const navPic = document.getElementById('nav-profile-pic');
          if (navPic) navPic.src = newPhoto;
        };
        reader.readAsDataURL(file);
      }
    });
  }

  // Saat load halaman, ambil foto dari localStorage
  document.addEventListener('DOMContentLoaded', () => {
    const savedPhoto = localStorage.getItem('userPhoto');
    if (savedPhoto) {
      const profilePic = document.getElementById('dropdown-profile-pic');
      if (profilePic) profilePic.src = savedPhoto;

      const navPic = document.getElementById('nav-profile-pic');
      if (navPic) navPic.src = savedPhoto;
    }
  });

    function logout() {
      localStorage.removeItem('isLoggedIn'); localStorage.removeItem('userName');
      localStorage.removeItem('userPhoto'); localStorage.removeItem('userAddress');
      localStorage.removeItem('userPhone');
      isLoggedIn = false; user = { name: '', photo: '', address: '', phone: '' }; cart = [];
      location.reload();
    }

    /*--- Navigation ---*/
    function goHome() {
      closeAllPanels();
      renderRecommendationGrid();
      window.scrollTo(0, 0);
      if (!isLoggedIn) {
        const loginModal = document.getElementById('login-modal');
        if (loginModal) loginModal.classList.add('show');
      }
    }

    function closeAllPanels() {
      closeFullPanel(); closeCartPanel(); closeCheckoutPanel(); closeAccountPanel();
      closeProductDetail(); closeOrderDetailPanel(); closeCategoryDetailPanel();
    }

    // -------------------------------
    // UI RENDERING
    // -------------------------------
    /*--- Render Recommendation Grid ---*/
    function renderRecommendationGrid() {
      const gridContainer = document.getElementById('recommendation-grid');
      if (!gridContainer) return;
      gridContainer.innerHTML = '';

      recommendationGridItems.forEach(item => {
        const gridItemDiv = document.createElement('div');
        gridItemDiv.className = 'grid-item';

        const img = document.createElement('img');
        img.src = item.imgSrc;
        img.alt = item.altText;
        gridItemDiv.appendChild(img);

        const span = document.createElement('span');
        span.innerText = item.text;
        gridItemDiv.appendChild(span);

        if (item.actionType === 'orderDetail') {
          gridItemDiv.onclick = () => openOrderDetailPanel(item.actionValue, item.isBase);
        } else if (item.actionType === 'categoryDetail') {
          gridItemDiv.onclick = () => openCategoryDetailPanel(item.actionValue);
        }
        gridContainer.appendChild(gridItemDiv);
      });
    }

    /*--- Render Product List ---*/
    function renderProducts(productArrayToRender = products) { // Default ke global products jika tidak ada argumen
        const productList = document.getElementById('product-list');
        if (!productList) {
            console.error("Product list element not found!");
            return;
        }

        productList.innerHTML = '';
        debugLog("Data yang akan dirender oleh renderProducts:", productArrayToRender);
        
        if (!productArrayToRender || productArrayToRender.length === 0) {
            // Jangan tampilkan pesan ini jika pesan error dari fetch sudah ada
            if (!productList.querySelector('p[style*="color:red"]')) {
                productList.innerHTML = '<p style="text-align:center; padding: 20px;">Tidak ada produk untuk ditampilkan saat ini.</p>';
            }
            return;
        }

        productArrayToRender.forEach(product => {
            // Validasi dasar untuk setiap produk
            if (
                !product ||
                typeof product.id === 'undefined' ||
                !product.title ||
                typeof product.price === 'undefined' ||
                !product.image
            ) {
                console.warn("Produk tidak valid dilewati saat rendering:", product);
                return;
            }

            const card = document.createElement('div');
            card.className = 'product-card';
        
            card.onclick = function() {
                openProductDetail(product);
            };

            const img = document.createElement('img');
            img.src = product.image; // PHP script should provide 'image' not 'image_url'
            img.alt = product.title;
            card.appendChild(img);

            const info = document.createElement('div');
            info.className = 'product-info';

            const title = document.createElement('div');
            title.className = 'product-title';
            title.innerText = product.title;
            info.appendChild(title);

            const price = document.createElement('div');
            price.className = 'product-price';
            price.innerText = 'Rp ' + Number(product.price).toLocaleString('id-ID');
            info.appendChild(price);

            const addBtn = document.createElement('div');
            addBtn.className = 'add-to-cart';
            addBtn.innerText = 'Tambah ke Keranjang';
            addBtn.onclick = (e) => {
                e.stopPropagation();
                addToCart(product);
            };
            info.appendChild(addBtn);

            card.appendChild(info);
            productList.appendChild(card);
        });
    }

    // -------------------------------
    // PANEL MANAGEMENT
    // -------------------------------
    /*--- Generic Full-Screen Panel (About, History) ---*/
    function openFullPanel(title, contentHTML) {
      const panelTitleEl = document.getElementById('full-screen-title');
      const panelContentEl = document.getElementById('full-screen-content');
      const panelEl = document.getElementById('full-screen-panel');
      if (!panelTitleEl || !panelContentEl || !panelEl) return;
      panelTitleEl.innerText = title;
      panelContentEl.innerHTML = contentHTML;
      panelEl.classList.add('show');
    }

    function closeFullPanel() {
      const panelEl = document.getElementById('full-screen-panel');
      if (panelEl) panelEl.classList.remove('show');
    }

    /*--- Favorites Panel Logic ---*/
    function openFavorites() { 
      openFullPanel('Barang Favorit', getFavoritesHTML());
    }

    function getFavoritesHTML() {
      if (favorites.length === 0) return '<p style="text-align:center; padding:20px;">Tidak ada produk favorit.</p>';
      let html = '<div style="display:flex;flex-wrap:wrap;gap:15px;justify-content:center;padding:10px;">';
      
      favorites.forEach((item, idx) => {
        const itemTitle = item.title || 'Tanpa Judul';
        const itemPrice = item.price || 0;
        const itemImage = item.image || 'https://via.placeholder.com/100';

        const itemDataString = JSON.stringify(item).replace(/"/g, '&quot;');

        html += `
          <div class="product-card" style="width:160px; margin-bottom:10px;">
            <img src="${itemImage}" alt="${itemTitle}" style="width:100%;height:100px;object-fit:cover; border-top-left-radius:10px; border-top-right-radius:10px;" 
                onclick="openProductDetail(${itemDataString})">
            <div class="product-info" style="padding:8px;">
              <div class="product-title" style="font-size:14px; white-space:nowrap; overflow:hidden; text-overflow:ellipsis;" 
                   onclick="openProductDetail(${itemDataString})">${itemTitle}</div>
              <div class="product-price" style="font-size:13px; margin-bottom:8px;">Rp ${Number(itemPrice).toLocaleString('id-ID')}</div>
              <button style="width:100%; background:#dc3545;color:#fff;border:none;padding:6px 8px;border-radius:5px;cursor:pointer;font-size:12px;"
                onclick="removeFavoriteByIndex(${idx})">Hapus Favorit</button>
            </div>
          </div>`;
      });

      html += '</div>';
      return html;
    }
    
    function removeFavoriteByIndex(index) {
      if (index > -1 && index < favorites.length) {
        const removedItem = favorites.splice(index, 1);
        saveFavorites();
        showNotification(`"${removedItem[0].title}" dihapus dari favorit.`, 'info');
        openFavorites();
      }
    }

    function openProductDetailFromFavorite(itemId) {
      const product = favorites.find(fav => (fav.id || fav.name) === itemId);
      if (product) { openProductDetail(product); }
      else { showNotification("Detail produk tidak ditemukan.", "error"); }
    }

    /*--- History Panel Logic ---*/
    function openHistory() { 
      openFullPanel('Riwayat Transaksi', getHistoryHTML()); 
    }

    function getHistoryHTML() {
      if (transactions.length === 0) return '<p style="text-align:center; padding:20px;">Belum ada riwayat transaksi.</p>';
      let html = '<div style="padding:10px;">';
      [...transactions].reverse().forEach((trx, originalIndex) => {
        const displayIndex = transactions.length - originalIndex;
        const totalAmount = trx.total || 0;
        html += `<div style="border:1px solid #ddd; border-radius:5px; margin-bottom:15px; padding:15px; background-color: #f9f9f9;">
          <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:10px;">
            <strong style="font-size: 1.1em;">Transaksi #${displayIndex}</strong>
            <small style="color:#555;">${trx.date}</small>
          </div>
          <ul style="list-style-type:none; padding-left:0; margin-bottom:10px;">`;
        (trx.items || []).forEach(item => {
          const itemPrice = item.unitPrice || item.price || 0;
          const itemTotal = item.total || ((item.quantity || 1) * itemPrice);
          html += `<li style="padding: 5px 0; border-bottom: 1px dashed #eee;">
                     ${item.title || 'Nama Item Tidak Ada'} (${item.quantity || 1} ${item.unit || 'pcs'}) - Rp ${itemTotal.toLocaleString('id-ID')}
                   </li>`;
          });
        html += `</ul>
          <strong style="display:block; text-align:right; font-size:1.1em; margin-top:10px;">Total: Rp ${Number(totalAmount).toLocaleString('id-ID')}</strong>
        </div>`;
      });
      html += '</div>';
      return html;
    }

    /*--- Favorite Toggling (Used in multiple places) ---*/
    function isFavorite(productId) { 
      return favorites.some(fav => (fav.id || fav.name) === productId);
    }

    function toggleFavorite(productId, buttonElement) {
      // Cari produk di array `products` (dari server), lalu di `categoryOptions`
      let product = products.find(p => p.id === productId);
      if (!product) { // Jika tidak ketemu di `products`, cari di kategori
          for (const categoryKey in categoryOptions) {
              product = categoryOptions[categoryKey].find(p => (p.id || p.name) === productId);
              if (product) break;
          }
      }
      // Jika masih tidak ketemu, coba cari di item rekomendasi dasar
      if (!product && productTitles.hasOwnProperty(productId)) {
          product = {
              id: productId,
              name: productTitles[productId], // gunakan name agar konsisten dengan categoryOptions
              title: productTitles[productId],
              price: productPrices[productId],
              image: productImages[productId],
              description: productDescriptions[productId]
          };
      }
      // Terakhir, coba cari di keranjang jika merupakan item custom
      if (!product) {
          const cartItem = cart.find(item => (item.id || item.title) === productId);
          if (cartItem) {
              product = { id: cartItem.id, name: cartItem.title, title: cartItem.title, price: cartItem.unitPrice, image: cartItem.image, description: "Item dari keranjang" };
          }
      }

      if (!product) {
          showNotification('Produk tidak ditemukan untuk difavoritkan.', 'error');
          return;
      }
      handleFavoriteToggle(product, buttonElement);
    }

    function handleFavoriteToggle(product, buttonElement) {
      const productIdentifier = product.id || product.name;
      const index = favorites.findIndex(fav => (fav.id || fav.name) === productIdentifier);
      
      if (index > -1) {
        favorites.splice(index, 1);
        showNotification(`"${product.title || product.name}" dihapus dari favorit.`, 'info');
        if (buttonElement) buttonElement.innerText = '+ Favorit';
      } else {
        const favoriteProduct = {
          id: product.id || product.name, 
          title: product.title || product.name, 
          price: product.price,
          image: product.image, 
          description: product.description || "Deskripsi tidak tersedia"
        };
        favorites.push(favoriteProduct);
        showNotification(`"${favoriteProduct.title}" ditambahkan ke favorit!`, 'success');
        if (buttonElement) buttonElement.innerText = 'Hapus Favorit';
      }
      saveFavorites();
      
      const favoritesPanel = document.getElementById('full-screen-panel');
      const favoritesTitle = document.getElementById('full-screen-title');
      if (favoritesPanel?.classList.contains('show') && favoritesTitle?.innerText === 'Barang Favorit') {
        openFavorites(); // Refresh panel jika sedang dibuka
      }
    }

    function saveFavorites() {
      try { 
        localStorage.setItem('favorites', JSON.stringify(favorites));
      }
      catch (e) { 
        console.error("Gagal menyimpan favorit:", e); 
        showNotification("Gagal menyimpan favorit.", "error");
      }
    }
    
    /*--- Order/Category Detail Panel ---*/
    function openOrderDetailPanel(productData, isBase) {
      const orderDetailPanel = document.getElementById('order-detail-panel');
      if (!orderDetailPanel) return;
      orderDetailPanel.style.display = 'block';
      
      let title, image, description, unit, price;
      
      if (isBase) {
        title = productTitles[productData];
        image = productImages[productData];
        description = productDescriptions[productData];
        unit = productUnits[productData];
        price = productPrices[productData];
        currentOrderType = productData;
        currentOrderIsBase = true;
      } else {
        title = productData.name;
        image = productData.image;
        description = productData.description || "Deskripsi produk tidak tersedia.";
        unit = productData.unit || "unit";
        price = productData.price;
        currentCategoryProduct = productData;
        currentOrderIsBase = false;
      }
      
      currentUnitPrice = price;
      const orderDetailTitleEl = document.getElementById('order-detail-title');
      if (orderDetailTitleEl) orderDetailTitleEl.innerText = title;
      
      const contentHTML = `
        <div style="text-align:center;">
          <img src="${image}" alt="${title}" style="max-width: 300px; border-radius: 8px; display: block; margin: 0 auto;"/>
        </div>
        <div class="pd-title">${title}</div>
        <div class="pd-desc">${description}</div>
        <div class="price-info">
          <p>Harga per ${unit}: Rp ${price.toLocaleString('id-ID')}</p>
        </div>
        <div class="quantity-info" style="display: flex; flex-direction: column; align-items: center; gap: 10px;">
          <div>
            <label for="order-quantity-input">Jumlah (${unit}): </label>
              <input type="number" id="order-quantity-input" min="1" value="1"
                    style="width:60px; text-align:center; padding: 5px; border: 1px solid #ccc; border-radius: 4px;"
                    oninput="updateOrderTotal()">
          </div>
          <p style="font-size: 1.1em; font-weight: bold;">Total Harga: Rp <span id="order-total-price">${price.toLocaleString('id-ID')}</span></p>
        </div>
        <button onclick="addOrderToCart()" style="display: block; margin: 20px auto 0; background: #28a745; color: #fff; border: none; padding: 10px 15px; border-radius: 5px; cursor: pointer;">Tambahkan ke Keranjang</button>
      `;
      const orderDetailContentEl = document.getElementById('order-detail-content');
      if (orderDetailContentEl) orderDetailContentEl.innerHTML = contentHTML;
    }

    function closeOrderDetailPanel() {
      const orderDetailPanel = document.getElementById('order-detail-panel');
      if (orderDetailPanel) orderDetailPanel.style.display = 'none';
      currentOrderType = '';
      currentCategoryProduct = null;
    }

    function updateOrderTotal() {
      const quantityInput = document.getElementById('order-quantity-input');
      const orderTotalPriceEl = document.getElementById('order-total-price');
      if (!quantityInput || !orderTotalPriceEl) return;
      const quantity = parseInt(quantityInput.value) || 1;
      const total = quantity * currentUnitPrice;
      orderTotalPriceEl.innerText = total.toLocaleString('id-ID');
    }

    function addOrderToCart() {
      const quantityInput = document.getElementById('order-quantity-input');
      if (!quantityInput) return;
      const quantity = parseInt(quantityInput.value) || 1;
      const total = quantity * currentUnitPrice;
      let item;
      
      if (currentOrderIsBase) {
        item = {
          id: currentOrderType, title: productTitles[currentOrderType], image: productImages[currentOrderType],
          quantity: quantity, unit: productUnits[currentOrderType], unitPrice: productPrices[currentOrderType], total: total
        };
      } else if (currentCategoryProduct) {
        item = {
          id: currentCategoryProduct.name, title: currentCategoryProduct.name, image: currentCategoryProduct.image,
          quantity: quantity, unit: currentCategoryProduct.unit || "unit", unitPrice: currentCategoryProduct.price, total: total
        };
      } else {
        console.error("Tidak ada produk yang dipilih untuk ditambahkan ke keranjang.");
        showNotification('Gagal menambahkan ke keranjang. Produk tidak ditemukan.', 'error');
        return;
      }
      cart.push(item);
      updateCartCount();
      showNotification(item.title + ' berhasil ditambahkan ke keranjang.', 'success');
      closeOrderDetailPanel();
    }

    function openCategoryDetailPanel(category) {
      const categoryDetailPanel = document.getElementById('category-detail-panel');
      const categoryDetailTitleEl = document.getElementById('category-detail-title');
      const container = document.getElementById('category-detail-content');
      if (!categoryDetailPanel || !categoryDetailTitleEl || !container) return;

      categoryDetailPanel.style.display = 'block';
      categoryDetailTitleEl.innerText = category === 'buah' ? 'Pilih Buah' : 'Pilih Sayuran';
      container.innerHTML = '';
      
      const itemsToDisplay = categoryOptions[category];
      if (!itemsToDisplay || itemsToDisplay.length === 0) {
        container.innerHTML = `<p>Tidak ada item dalam kategori ini.</p>`;
        return;
      }
      
      itemsToDisplay.forEach((option) => {
        const card = document.createElement('div');
        card.className = 'product-card';
        card.style.cursor = 'pointer';
        card.style.width = '150px';
        card.onclick = function() { openOrderDetailPanel(option, false); closeCategoryDetailPanel(); };
        card.innerHTML = `
          <img src="${option.image}" alt="${option.name}" style="width:100%; height:100px; object-fit:cover;">
          <div class="product-info" style="text-align:center; padding: 8px;">
            <div class="product-title" style="font-size: 14px;">${option.name}</div>
            <div class="product-price" style="font-size: 13px;">Rp ${option.price.toLocaleString('id-ID')}</div>
          </div>
        `;
        container.appendChild(card);
      });
    }

    function closeCategoryDetailPanel() {
      const categoryDetailPanel = document.getElementById('category-detail-panel');
      if (categoryDetailPanel) categoryDetailPanel.style.display = 'none';
    }

    /*--- Product Detail Panel ---*/
    function openProductDetail(product) {
      const panel = document.getElementById('product-detail-panel');
      const content = document.getElementById('product-detail-content');
      if (!panel || !content) return;
      
      if (!product || typeof product.id === 'undefined') {
        console.error("Invalid product data for detail view:", product);
        content.innerHTML = "<p>Detail produk tidak tersedia.</p>";
        panel.classList.add('show');
        return;
      }
      
      content.innerHTML = `
        <div style="text-align:center;">
          <img class="pd-product-image" src="${product.image || 'https://via.placeholder.com/300'}" alt="${product.title || 'Gambar Produk'}">
        </div>
        <div class="pd-title">${product.title || 'Nama Produk Tidak Tersedia'}</div>
        <div class="pd-price">Rp ${(Number(product.price) || 0).toLocaleString('id-ID')}</div>
        <div class="pd-desc">${product.description || 'Deskripsi tidak tersedia.'}</div>
        <div class="pd-actions">
          <button class="pd-buy" onclick="buyNow(${product.id})">Beli Langsung</button>
          <button class="pd-add" onclick="addToCartFromDetail(${product.id})">+ Keranjang</button>
          <button class="pd-fav" onclick="toggleFavorite(${product.id}, this)">
            ${isFavorite(product.id) ? 'Hapus Favorit' : '+ Favorit'}
          </button>
        </div>
      `;
      panel.classList.add('show');
    }

    function closeProductDetail() {
      const panel = document.getElementById('product-detail-panel');
      if (panel) panel.classList.remove('show');
    }

    function buyNow(productId) {
      const product = products.find(p => p.id === productId); // Cari di global products
      if (product) {
        const item = {
          id: product.id, title: product.title, image: product.image, quantity: 1,
          unit: product.unit || "pcs", unitPrice: product.price, total: product.price
        };
        cart.push(item);
        updateCartCount();
        showNotification(product.title + ' ditambahkan untuk pembelian langsung.', 'success');
        closeProductDetail();
        openCartPanel();
      } else { 
        showNotification('Produk tidak ditemukan.', 'error');
      }
    }

    function addToCartFromDetail(productId) {
      const product = products.find(p => p.id === productId); // Cari di global products
      if (product) {
        addToCart(product); // Gunakan fungsi addToCart yang sudah ada
      } else { 
        showNotification('Produk tidak ditemukan.', 'error');
      }
    }

    /*--- Cart Panel ---*/
    function addToCart(product) {
      if (!product || typeof product.id === 'undefined') {
        showNotification('Gagal menambahkan produk tidak valid.', 'error');
        return;
      }
      
      const existingItemIndex = cart.findIndex(item => (item.id || item.name) === (product.id || product.name));
      
      if (existingItemIndex > -1) {
        cart[existingItemIndex].quantity++;
        cart[existingItemIndex].total = cart[existingItemIndex].quantity * cart[existingItemIndex].unitPrice;
        showNotification(`Jumlah ${product.title} di keranjang diperbarui.`, 'success');
      } else {
        const item = {
          id: product.id || product.name,
          title: product.title || product.name,
          image: product.image,
          quantity: 1,
          unit: product.unit || "pcs",
          unitPrice: product.price,
          total: product.price
        };
        cart.push(item);
        showNotification(product.title + ' berhasil ditambahkan ke keranjang.', 'success');
      }
      
      updateCartCount();
    }
    
    function openCartPanel() {
      const cartPanel = document.getElementById('cart-panel');
      if (!cartPanel) return;
      cartPanel.style.bottom = '0%';
      
      const cartContent = document.getElementById('cart-panel-content');
      const cartTotalEl = document.getElementById('cart-total');
      if (!cartContent || !cartTotalEl) return;
      
      cartContent.innerHTML = '';
      if (cart.length === 0) {
        cartContent.innerHTML = '<p style="text-align:center; padding:20px;">Keranjang kosong....</p>';
        cartTotalEl.innerText = 'Total: Rp 0';
        return;
      }

      let grandTotal = 0;
      cart.forEach((item, index) => {
        item.total = Number(item.quantity) * Number(item.unitPrice) || 0;
        grandTotal += item.total;
        
        const itemDiv = document.createElement('div');
        itemDiv.className = 'cart-item';
        
        itemDiv.innerHTML = `
          <img src="${item.image || 'https://via.placeholder.com/60'}" alt="${item.title || 'Item'}">
          <div class="cart-item-info" style="flex-grow:1;">
            <h4>${item.title || 'Nama Item Tidak Ada'}</h4>
            <p>Rp ${item.total.toLocaleString('id-ID')}</p>
            
            <div class="quantity-controls" style="display: flex; align-items: center; gap: 8px; margin-top: 5px;">
              <button class="quantity-btn" onclick="changeQuantity(${index}, -1)">-</button>
              <span class="quantity-text">${item.quantity || 1} ${item.unit || 'pcs'}</span>
              <button class="quantity-btn" onclick="changeQuantity(${index}, 1)">+</button>
            </div>

          </div>
          <div class="cart-item-actions">
            <button onclick="removeCartItem(${index})">Hapus</button>
          </div>
        `;
        cartContent.appendChild(itemDiv);
      });

      cartTotalEl.innerText = 'Total: Rp ' + grandTotal.toLocaleString('id-ID');
    }

    function closeCartPanel() {
      const cartPanel = document.getElementById('cart-panel');
      if (cartPanel) cartPanel.style.bottom = '-100%';
    }

    function removeCartItem(index) {
      if (index > -1 && index < cart.length) {
        const removedItem = cart.splice(index, 1);
        updateCartCount();
        openCartPanel(); // Refresh
        if (removedItem.length > 0) showNotification(`"${removedItem[0].title}" dihapus dari keranjang.`, 'info');
      }
    }

    function updateCartCount() {
      const count = cart.length;
      const cartCountEl = document.getElementById('cart-count');
      if (cartCountEl) cartCountEl.innerText = count;
    }
    
    function changeQuantity(itemIndex, changeAmount) {
      const item = cart[itemIndex];
      if (!item) return;

      item.quantity += changeAmount;

      if (item.quantity <= 0) {
        removeCartItem(itemIndex);
      } else {
        item.total = item.quantity * item.unitPrice;
        openCartPanel(); // Refresh panel untuk update total
      }
    }

    /*--- Checkout Panel ---*/
    function goCheckout() {
      if (cart.length === 0) {
        showNotification('Keranjang kosong!', 'info');
        return;
      }
      closeCartPanel();
      openCheckoutPanel();
    }

    function openCheckoutPanel() {
      const checkoutPanel = document.getElementById('checkout-panel');
      if (!checkoutPanel) return;
      checkoutPanel.classList.add('show');
      
      const checkoutItemsContainer = document.getElementById('checkout-items');
      if (!checkoutItemsContainer) return;
      checkoutItemsContainer.innerHTML = '';

      const confirmButton = checkoutPanel.querySelector('button[onclick="confirmOrder()"]');
      if (cart.length === 0) {
        checkoutItemsContainer.innerHTML = '<p style="text-align:center; padding:20px;">Tidak ada item untuk checkout.</p>';
        if (confirmButton) confirmButton.style.display = 'none';
        return;
      } else {
        if (confirmButton) confirmButton.style.display = 'block';
      }
      
      let grandTotal = 0;
      cart.forEach((item) => {
        item.total = Number(item.total) || 0;
        grandTotal += item.total;
        
        // Menggunakan layout .checkout-item yang sudah ada
        const itemDiv = document.createElement('div');
        itemDiv.className = 'checkout-item'; 
        
        itemDiv.innerHTML = `
          <img src="${item.image || 'https://via.placeholder.com/60'}" alt="${item.title || 'Item'}">
          <div class="checkout-item-info">
            <h4>${item.title || 'Nama Item Tidak Ada'}</h4>
            <p>${item.quantity || 1} ${item.unit || 'pcs'} x Rp ${Number(item.unitPrice).toLocaleString('id-ID')}</p>
            <p style="font-weight:bold;">Subtotal: Rp ${item.total.toLocaleString('id-ID')}</p>
          </div>
        `;
        checkoutItemsContainer.appendChild(itemDiv);
      });

      const oldTotalDiv = checkoutItemsContainer.querySelector('.checkout-total');
      if (oldTotalDiv) oldTotalDiv.remove();
      
      const totalDiv = document.createElement('div');
      totalDiv.className = 'checkout-total';
      totalDiv.innerText = 'Grand Total: Rp ' + grandTotal.toLocaleString('id-ID');
      checkoutItemsContainer.appendChild(totalDiv);
    }

    function closeCheckoutPanel() {
      const checkoutPanel = document.getElementById('checkout-panel');
      if (checkoutPanel) checkoutPanel.classList.remove('show');
    }

    function confirmOrder() {
      if (cart.length === 0) {
        showNotification('Keranjang kosong!', 'error');
        return;
      }
      document.getElementById('checkout-audio')?.play().catch(e => console.log("Audio play failed:", e));
      
      const newTransaction = {
        date: new Date().toLocaleString('id-ID', { dateStyle: 'medium', timeStyle: 'short' }),
        items: JSON.parse(JSON.stringify(cart)),
        total: cart.reduce((acc, c) => acc + (Number(c.total) || 0), 0)
      };
      
      transactions.push(newTransaction);
      try { 
        localStorage.setItem('transactions', JSON.stringify(transactions)); 
      }
      catch (e) { 
        console.error("Gagal menyimpan transaksi:", e);
        showNotification("Gagal menyimpan riwayat transaksi.", "error"); 
      }
      
      cart = [];
      updateCartCount();
      closeCheckoutPanel();
      showNotification('Pesanan berhasil dikonfirmasi!', 'success');
    }

    /*--- Account Panel & Profile Dropdown ---*/
    function toggleProfileDropdown() {
      const dropdown = document.getElementById('profile-dropdown');
      if (!dropdown) return;
      if (dropdown.style.display === 'flex') {
        dropdown.style.display = 'none';
      } else { 
        dropdown.style.display = 'flex'; 
        dropdown.style.flexDirection = 'column';
      }
    }
    
    function closeProfileDropdown() {
      const dropdown = document.getElementById('profile-dropdown');
      if (dropdown) dropdown.style.display = 'none';
    }

    function openAccount() {
      closeProfileDropdown();
      const accountNameEl = document.getElementById('account-name');
      const accountAddressEl = document.getElementById('account-address');
      const accountPhoneEl = document.getElementById('account-phone');
      const editBtn = document.getElementById('account-edit-btn');
      const saveBtn = document.getElementById('account-save-btn');
      const accountPanel = document.getElementById('account-panel');
      if (!accountNameEl || !accountAddressEl || !accountPhoneEl || !editBtn || !saveBtn || !accountPanel) return;

      accountNameEl.value = user.name;
      accountAddressEl.value = user.address || '';
      accountPhoneEl.value = user.phone || '';
      
      accountNameEl.disabled = true; 
      accountAddressEl.disabled = true; 
      accountPhoneEl.disabled = true;
      
      editBtn.style.display = 'inline-block';
      saveBtn.style.display = 'none';
      
      accountPanel.classList.add('show');
    }

    function closeAccountPanel() {
      const accountPanel = document.getElementById('account-panel');
      if (accountPanel) accountPanel.classList.remove('show');
    }

    function editAccount() {
      const nameEl = document.getElementById('account-name');
      const addressEl = document.getElementById('account-address');
      const phoneEl = document.getElementById('account-phone');
      const editBtn = document.getElementById('account-edit-btn');
      const saveBtn = document.getElementById('account-save-btn');
      
      if (nameEl) nameEl.disabled = false;
      if (addressEl) addressEl.disabled = false; 
      if (phoneEl) phoneEl.disabled = false;
      if (editBtn) editBtn.style.display = 'none'; 
      if (saveBtn) saveBtn.style.display = 'inline-block';
    }

    function saveAccount() {
      const nameEl = document.getElementById('account-name');
      const addressEl = document.getElementById('account-address');
      const phoneEl = document.getElementById('account-phone');
      const editBtn = document.getElementById('account-edit-btn');
      const saveBtn = document.getElementById('account-save-btn');
      const dropdownProfileNameEl = document.getElementById('dropdown-profile-name');
      if (!nameEl || !addressEl || !phoneEl || !editBtn || !saveBtn) return;

      const newName = nameEl.value; 
      const newAddress = addressEl.value;
      const newPhone = phoneEl.value;
      
      if (newName.trim() === "") { 
        showNotification("Nama tidak boleh kosong.", "error"); 
        return;
      }
      
      user.name = newName; 
      user.address = newAddress; 
      user.phone = newPhone;
      
      localStorage.setItem('userName', newName); 
      localStorage.setItem('userAddress', newAddress); 
      localStorage.setItem('userPhone', newPhone);
      
      if (dropdownProfileNameEl) dropdownProfileNameEl.innerText = newName;
      
      showNotification('Data akun berhasil disimpan!', 'success');
      
      nameEl.disabled = true; 
      addressEl.disabled = true; 
      phoneEl.disabled = true;
      editBtn.style.display = 'inline-block'; 
      saveBtn.style.display = 'none';
    }
    // -------------------------------
    // UI HELPERS & UTILITIES
    // -------------------------------
    /*--- Dark Mode ---*/
    function toggleDarkMode() {
      darkMode = !darkMode;
      const darkModeIcon = document.getElementById('dark-mode-icon');
      if (darkMode) {
        document.body.classList.add('dark-mode');
        localStorage.setItem('darkMode', 'true');
        if (darkModeIcon) darkModeIcon.src = "https://img.icons8.com/ios-filled/24/ffffff/sun--v1.png";
      } else {
        document.body.classList.remove('dark-mode');
        localStorage.setItem('darkMode', 'false');
        if (darkModeIcon) darkModeIcon.src = "https://img.icons8.com/ios-filled/24/000000/moon-symbol.png";
      }
    }

    /*--- Audio ---*/
    function playConceptAudio() {
      setTimeout(() => {
        const conceptAudio = document.getElementById('concept-audio');
        if (conceptAudio) conceptAudio.play().catch(e => console.log("Autoplay Gagal untuk concept-audio:", e));
      }, 7800);
    }

    function fadeInBgm(audioElement, duration) {
      if (!audioElement) return;
      audioElement.volume = 0;
      audioElement.play().then(() => {
        const step = 50;
        const increment = step / duration;
        let currentVolume = 0;
        const fadeAudio = setInterval(() => {
          currentVolume += increment;
          if (currentVolume < 1) {
            audioElement.volume = Math.min(currentVolume, 1);
          } else {
            audioElement.volume = 1;
            clearInterval(fadeAudio);
          }
        }, step);
      }).catch(err => {
        console.error("Error saat memulai BGM:", err);
      });
    }

    function isBgmPlaying(bgm) {
      return bgm && bgm.currentTime > 0 && !bgm.paused && !bgm.ended && bgm.readyState > 2;
    }

    /*--- Notifications ---*/
    function showNotification(message, type = 'success', duration = 3000) {
      let notifContainer = document.getElementById('notification-container');
      if (!notifContainer) {
        notifContainer = document.createElement('div');
        notifContainer.id = 'notification-container';
        Object.assign(notifContainer.style, {
          position: 'fixed', top: '20px', right: '20px', zIndex: '2000',
          display: 'flex', flexDirection: 'column', gap: '10px'
        });
        document.body.appendChild(notifContainer);
      }
      const notif = document.createElement('div');
      notif.className = 'notification ' + type;
      notif.innerText = message;
      Object.assign(notif.style, {
        backgroundColor: (type === 'success' ? '#28a745' : (type === 'error' ? '#dc3545' : '#007bff')),
        color: '#fff', padding: '10px 20px', borderRadius: '5px',
        boxShadow: '0 2px 5px rgba(0,0,0,0.2)', opacity: '0', transition: 'opacity 0.5s ease'
      });
      notifContainer.appendChild(notif);
      setTimeout(() => { notif.style.opacity = '1'; }, 10);
      setTimeout(() => {
        notif.style.opacity = '0';
        setTimeout(() => { if (notif.parentNode === notifContainer) notifContainer.removeChild(notif); }, 500);
      }, duration);
    }

    /*--- Animations (Fade) ---*/
    function fadeOut(element, duration = 300) {
      if (!element || window.getComputedStyle(element).display === 'none') return;
      element.style.transition = `opacity ${duration}ms ease`;
      element.style.opacity = window.getComputedStyle(element).opacity || '1'; 
      element.offsetHeight; 
      element.style.opacity = '0';
      setTimeout(() => { element.style.display = 'none'; }, duration);
    }

    function fadeIn(element, displayStyle = 'block', duration = 300) {
      if (!element || window.getComputedStyle(element).display !== 'none') return;
      element.style.display = displayStyle;
      element.style.opacity = '0';
      element.style.transition = `opacity ${duration}ms ease`;
      element.offsetHeight; 
      element.style.opacity = '1';
    }

    // -------------------------------
    // GLOBAL EVENT LISTENERS
    // -------------------------------

    /*--- Banner Slider (Fixed & Stable) ---*/
document.addEventListener('DOMContentLoaded', () => {
  const banner = document.getElementById('banner');
  const prevButton = document.getElementById('prevBanner');
  const nextButton = document.getElementById('nextBanner');

  if (!banner || !prevButton || !nextButton) {
    console.error("Banner elements not found");
    return;
  }

  // Ambil koleksi gambar asli (sebelum cloning)
  const originalItems = Array.from(banner.children || []);
  const countOriginal = originalItems.length;
  if (countOriginal === 0) return;

  // Clone untuk efek infinite
  const firstClone = originalItems[0].cloneNode(true);
  const lastClone = originalItems[countOriginal - 1].cloneNode(true);
  banner.appendChild(firstClone);
  banner.insertBefore(lastClone, originalItems[0]);

  // Semua elemen setelah cloning
  const allBannerElements = Array.from(banner.children);
  const totalIncludingClones = allBannerElements.length;

  // Lebar setiap item dalam persen (untuk layout flex)
  const itemWidthPercentage = 100 / totalIncludingClones;
  banner.style.width = `${totalIncludingClones * 100}%`;
  allBannerElements.forEach(item => {
    if (item.style) item.style.flex = `0 0 ${itemWidthPercentage}%`;
  });

  // Posisi awal menunjuk ke item pertama yang asli (index 1)
  let currentIndex = 1;
  let isTransitioning = false;
  let autoSlideInterval = null;

  // Pastikan transform inisialisasi tanpa transisi
  banner.style.transition = 'none';
  banner.style.transform = `translateX(-${currentIndex * itemWidthPercentage}%)`;
  // small tick agar browser menerapkan perubahan tanpa animasi
  requestAnimationFrame(() => {
    banner.style.transition = ''; // pulihkan nilai transisi default (jika nanti dibutuhkan)
  });

  // Fungsi safe untuk pindah banner
  function updateBanner(newIndex, withTransition = true) {
    // Jika sedang transisi, jangan terima perintah baru
    if (isTransitioning) return;

    // clamp newIndex ke rentang 0..(countOriginal+1) karena ada dua clone
    const maxIndex = countOriginal + 1;
    if (newIndex < 0) newIndex = 0;
    if (newIndex > maxIndex) newIndex = maxIndex;

    // Hanya set flag transitioning jika kita benar-benar akan memakai transition
    if (withTransition) {
      isTransitioning = true;
      banner.style.transition = 'transform 0.6s ease-in-out';
    } else {
      banner.style.transition = 'none';
    }

    currentIndex = newIndex;
    banner.style.transform = `translateX(-${currentIndex * itemWidthPercentage}%)`;

    // Jika tidak ada transition (withTransition === false), reset isTransitioning segera
    if (!withTransition) {
      // allow next tick for safety
      requestAnimationFrame(() => {
        isTransitioning = false;
      });
    }
  }

  // Hanya tangani transitionend untuk properti transform
  function handleTransitionEnd(e) {
    if (e && e.propertyName && e.propertyName !== 'transform') return;

    const firstRealIndex = 1;
    const lastRealIndex = countOriginal;

    // Jika melewati sebelum elemen pertama (0 adalah lastClone), jump ke lastRealIndex
    if (currentIndex === 0) {
      banner.style.transition = 'none';
      currentIndex = lastRealIndex;
      banner.style.transform = `translateX(-${currentIndex * itemWidthPercentage}%)`;
    }

    // Jika melewati setelah elemen terakhir (countOriginal+1 adalah firstClone), jump ke firstRealIndex
    if (currentIndex === countOriginal + 1) {
      banner.style.transition = 'none';
      currentIndex = firstRealIndex;
      banner.style.transform = `translateX(-${currentIndex * itemWidthPercentage}%)`;
    }

    // biarkan browser repaint lalu izinkan transisi berikutnya
    requestAnimationFrame(() => {
      isTransitioning = false;
    });
  }

  // Event Listeners tombol
  prevButton.addEventListener('click', () => {
    updateBanner(currentIndex - 1, true);
  });
  nextButton.addEventListener('click', () => {
    updateBanner(currentIndex + 1, true);
  });

  // Tangani akhir transisi
  banner.addEventListener('transitionend', handleTransitionEnd);

  // Auto slide dengan safety (hindari multiple intervals)
  function startAutoSlide() {
    stopAutoSlide();
    autoSlideInterval = setInterval(() => {
      updateBanner(currentIndex + 1, true);
    }, 3000);
  }
  function stopAutoSlide() {
    if (autoSlideInterval) {
      clearInterval(autoSlideInterval);
      autoSlideInterval = null;
    }
  }

  // Pause saat hover (desktop) atau touchstart (mobile)
  banner.addEventListener('mouseenter', stopAutoSlide);
  banner.addEventListener('mouseleave', startAutoSlide);
  banner.addEventListener('touchstart', stopAutoSlide, { passive: true });
  banner.addEventListener('touchend', startAutoSlide, { passive: true });

  // Inisialisasi: posisi tanpa transisi, lalu mulai auto-slide
  updateBanner(currentIndex, false);
  startAutoSlide();
});


    /*--- Global Click (Close Dropdown) ---*/
    window.addEventListener('click', function(event) {
      const profileDropdown = document.getElementById('profile-dropdown');
      const profilePic = document.getElementById('nav-profile-pic');
      if (profileDropdown?.style.display === 'flex' && !profileDropdown.contains(event.target) && event.target !== profilePic) {
        closeProfileDropdown();
      }
    });
</script>
<!-- =========================
     Footer (Desktop Only)
========================= -->
<footer id="desktop-footer">
  <div class="footer-content">
    <p>&copy; 2025 Demo Belanja. Semua hak cipta dilindungi.</p>
    <p>
      <a href="#">Tentang Kami</a> |
      <a href="#">Kebijakan Privasi</a> |
      <a href="#">Kontak</a>
    </p>
  </div>
</footer>

<!-- =========================
     Footer Navbar (Mobile)
========================= -->
<div id="mobile-footer-nav">
  <a href="#" class="footer-nav-item">
    <img src="https://img.icons8.com/ios-glyphs/24/home.png" alt="Home" />
    <span>Beranda</span>
  </a>
  <a href="#" class="footer-nav-item">
    <img src="https://img.icons8.com/ios-glyphs/24/search--v1.png" alt="Cari" />
    <span>Cari</span>
  </a>
  <a href="#" class="footer-nav-item">
    <img src="https://img.icons8.com/ios-glyphs/24/shopping-cart.png" alt="Keranjang" />
    <span>Keranjang</span>
  </a>
  <a href="#" class="footer-nav-item">
    <img src="https://img.icons8.com/ios-glyphs/24/user.png" alt="Akun" />
    <span>Akun</span>
  </a>
</div>

<style>
/*========================== FOOTER DAN NAVBAR MOBILE ==========================*/

/* Navbar bawah: default sembunyi di desktop */
#mobile-footer-nav {
  display: none;
  position: fixed;
  bottom: 0;
  left: 0;
  width: 100%;
  background: #ffffff;
  border-top: 1px solid #ddd;
  justify-content: space-around;
  align-items: center;
  padding: 8px 0;
  z-index: 9999;
}

#mobile-footer-nav .footer-nav-item {
  display: flex;
  flex-direction: column;
  align-items: center;
  font-size: 12px;
  color: #444;
  text-decoration: none;
}

#mobile-footer-nav .footer-nav-item img {
  width: 24px;
  height: 24px;
  margin-bottom: 2px;
}

/* Footer desktop tampil default */
#desktop-footer {
  background: #ffffff;
  border-top: 1px solid #ddd;
  padding: 20px;
  text-align: center;
  color: #555;
  font-size: 14px;
  position: relative;
  z-index: 100;
}

/* Responsif: ubah tampilan saat mobile */
@media (max-width: 768px) {
  #desktop-footer {
    display: none; /* sembunyikan footer desktop di HP */
  }
   .profile-pic {
     display: none;
    }

  #mobile-footer-nav {
    display: flex; /* tampilkan navbar bawah di HP */
  }
}
</style>

</body>
</html>