import { Helmet } from 'react-helmet-async';

interface SEOProps {
  title?: string;
  description?: string;
  path?: string;
  image?: string;
  type?: string;
}

const SITE_NAME = "Let's Skydive HK";
const BASE_URL = 'https://letskydivehk.com';
const DEFAULT_IMAGE = 'https://storage.googleapis.com/gpt-engineer-file-uploads/YIBNqLgbMzXE1mF8E9QRc5LQB1d2/social-images/social-1769577669200-We operate in.png.PNG';
const DEFAULT_DESCRIPTION = "香港跳傘預約平台：泰國芭堤雅、清邁，珠海、惠州、海南、深圳 iFLY。雙人跳傘及 A-Licence 跳傘牌照課程。Tandem skydiving & A-Licence courses for Hong Kong travellers in Thailand and China.";

export function SEO({ title, description, path = '/', image, type = 'website' }: SEOProps) {
  const pageTitle = title ? `${title} | ${SITE_NAME}` : `香港跳傘 ${SITE_NAME}｜泰國、中國雙人跳傘及 A-Licence 跳傘牌照`;
  const pageDescription = description || DEFAULT_DESCRIPTION;
  const pageUrl = `${BASE_URL}${path}`;
  const pageImage = image || DEFAULT_IMAGE;

  return (
    <Helmet>
      <title>{pageTitle}</title>
      <meta name="description" content={pageDescription} />
      <link rel="canonical" href={pageUrl} />

      {/* Open Graph */}
      <meta property="og:type" content={type} />
      <meta property="og:title" content={pageTitle} />
      <meta property="og:description" content={pageDescription} />
      <meta property="og:url" content={pageUrl} />
      <meta property="og:image" content={pageImage} />
      <meta property="og:site_name" content={SITE_NAME} />

      {/* Twitter */}
      <meta name="twitter:card" content="summary_large_image" />
      <meta name="twitter:title" content={pageTitle} />
      <meta name="twitter:description" content={pageDescription} />
      <meta name="twitter:image" content={pageImage} />
    </Helmet>
  );
}
