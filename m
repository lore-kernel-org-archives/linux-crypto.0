Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206259;
	b=b/y0njK0h58Uc08rtwTssOstQbZskbL+GM7A2ge83ZTCSlHxrX7f7BSKXgkS11FZkXhz
	 /mJJabuRfM6fyGhcBdpBdmGMxZWBVAqlpo8Ec5z56fOo6IBGbsR5p293e9wWBjUel5pBi
	 fwxth6Actqiob+5jmeccZX6qbm6ytlOL9kcmfrImfatgtX8vsrxcab53kUk0YiQccO1mf
	 XzxVTmD2h2VO+jCH/SRx0q5Xq1LXIX56MaRLdhW+kU27OzU435+LsPFL0wMx8b5cBMXqt
	 oZABtDUV/IOj73gxvRK7p+5ugOK8k9MWZYZP0G8s8fuWz5Ppi9eZuV8JV0u5BVecjVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XZeii/VW214rh0vsKwtrU2Ok4yszGoZRil5bEJfNkjY=;
	b=GAOjw3sSZLcYLKoAmzW4n+mPNamzok08h1VZUjzutT7OqOEoPXqI8gX4AHVgVWlwptJB
	 rFpMGYiRY0eAqldYDc6Ib6p5ioO5jDzkJiwznx+e6jZfUZzTnFC25pxj1lNj16OdFqLlB
	 0SD/zEnnzLmxRPAIw3jh4zS7IUdfCUMHs2aPi/F3z2ivkYJzTwVUIVsMG2xSkIJC7C6Gz
	 f+KJGKmpDy2/RJENF/PKfB8IpE3dX9APtUmBwb5qxrFETNoGOxiEaKW3Hx7A7kJgfhTd6
	 6/1X5AnA58YlLOAcptqRUWmBIIEQvkKOVX5okuDINph9bzJ8CsWdsLnxOI2M+3XzMOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="EfbG/G5s";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4F8E60A260B
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 10:10:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4F8E60A260B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EfbG/G5s
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so77734605e9.0
        for <linux-crypto@vger.kernel.org>; Wed, 02 Dec 2026 02:10:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206257; x=1796811057; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XZeii/VW214rh0vsKwtrU2Ok4yszGoZRil5bEJfNkjY=;
        b=EfbG/G5smTCmK0rLQxAzLRk3Ynb+Ue4vaD1AEtHN7fubgZreyJWw57Je7rY/bRtS0y
         50VfqTJRumoiIEmj6rtr4gh5yk9MGfxy7fZ0tmv+IlO8mQ75Bw8cAv55VI0nDooCfOO8
         /zGc5BLhid7C2E+L9iGbXi/WMfCsxXnJCmG5yoWRhfv9kFhco8J/0GQi2IzYT5/ZlF5J
         rR5TCu7v3dnx/I5Zs5l+r30z3uyZVo6CfIQEXLem9RETNjdodZEqVbRPhFkDUV6i7Q5c
         3zp5KmbvHDCanK+nMRV8GnWQBFw7DNCYdztN7jjzL3m2NsIm+mUOA0tr9BehqjKK7uUS
         TLOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206257; x=1796811057;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XZeii/VW214rh0vsKwtrU2Ok4yszGoZRil5bEJfNkjY=;
        b=IbrHncEpkS70w8ToMitiAQFRKVWZVlPUwUNabTPn92NDVFcvKbHEFO40fHtbNaXyeL
         UImSSWFonD/crd9QAhwGqN3CkJpjz0uqLvMA7EeJaULOK6anjov/siGXvKyzph3KooS5
         lkxZgCopR6drCCVD5vDLBbtYXY7ZSZZUyBD7Mr9wIri+pLL8k6P57FEkU0qhc9jAXsKB
         wN7rKksTI+E6z/hx9gbrGcfhhnJxbg4By6XRNADffxaZ4eu76sVD2oD0zLGCW1T7GCDo
         IPwjfWbvm5iXrOeP2Yh+m4LqzkeSwVCKOCgdKXRWNggTpO27wPa+0t4z1Rw//IUcl/S9
         RE5Q==
X-Gm-Message-State: APuU4Z/GSWKS58zaVXlWXQ+ux1QzTB3zJUlWEjm8lAdDJWTGoDiaPGZU
	7yxr8gniP3S3OMCHiKecvRSFHsitOgRAhT/AGr3wYRIedJA0DrC7ks8T
X-Gm-Gg: AZFdTZdTGoEB/s6tPRLWmnNVsJWa4CkjXmL5cBSZlTdVV1spz+3pHd6ewSKgZwvM8SC
	OeKi1UWwJAXFB9E21C1l+eWisSfNYWNUISIxD4BbVVSUxjnEGwTOBY8+EgSEawT+4oFAYCbcssf
	J40RsfURFVrrgNehbe2XrPFKK5oFAMQOHx9+2w9/wXqfAFwLPx6BjctdR6RCtY0DmvQguUKz2Cu
	+hmVpqueHwqbCISQNDUBxldlhACHFsALU2WSSsgZlYvChazrbUd8Njr8vVq/aWuou5617FEhju6
	XABbJF3cspoTdY5ewjBpfsTzoM5BIgTQeeLPY9LI/+aRI6r+/6KbFt5gxPaIrrotSIGryZSSA+i
	1ul2gZyV4F40LcK4auT3eKbKsQkqkXgKL4U1PHhirfdXd/DZSQZ2o/aBdknZV7EhoVVy+ynqWfP
	EGdum/rhNUbAkpSYUBynvwW2o6+wx76AqcsAe1ZDUInONb/VPrSMmZoOD7i7B7/NGeTQ/Y9rkGu
	XXcq0Z955a9re5nXetAsD9b5s8FCxddTrefBEselEpFvEBNk0es0u/a5TE7Yj9w+tT9lWCfELoN
	G3ADti/vGM8UjSR1Q6Ac3kzQvIsbu2KMIjOfPbIPbZ0O4Q==
X-Received: by 2002:a05:600c:e553:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bb94573c9amr560453265e9.2.1796206257201;
        Wed, 02 Dec 2026 02:10:57 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:55 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: [PATCH v15 28/35] crypto: amlogic: drop redundant A1 platform data
Date: Wed,  2 Dec 2026 11:10:29 +0100
Message-ID: <20261202101036.116145-8-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

meson_a1_pdata is identical to meson_g12a_pdata; drop the duplicate and
reuse
meson_g12a_pdata for the A1 and S4 match entries.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-core.c | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index c11d7d8250ea..d11319425d5f 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -305,14 +305,6 @@ static const struct meson_pdata meson_axg_pdata = {
 	.support_192bit_key = true,
 };
 
-static const struct meson_pdata meson_a1_pdata = {
-	.descs_reg = 0x0,
-	.status_reg = 0x8,
-	.setup_desc_cnt = 1,
-	.hasher_supported = true,
-	.support_192bit_key = false,
-};
-
 static const struct of_device_id meson_crypto_of_match_table[] = {
 	{
 		.compatible = "amlogic,gxl-crypto",
@@ -328,11 +320,11 @@ static const struct of_device_id meson_crypto_of_match_table[] = {
 	},
 	{
 		.compatible = "amlogic,a1-crypto",
-		.data = &meson_a1_pdata,
+		.data = &meson_g12a_pdata,
 	},
 	{
 		.compatible = "amlogic,s4-crypto",
-		.data = &meson_a1_pdata,
+		.data = &meson_g12a_pdata,
 	},
 	{},
 };
-- 
2.47.3

