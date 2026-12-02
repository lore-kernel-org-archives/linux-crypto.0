Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206074;
	b=L7i4WO8LWxFGgmFEKjwrDVHJs7j/OzkJlCYs/121wT7SjAAg7ePstsOi5jwxv0OZPZOg
	 7vduGBqk7IncO2ea+cjq03TD41xTzDLRUp5KxfXTaeTSgOLZbLPUNbCifnHrmkSPLDIZp
	 HDrx3WQCVsC0Jb1xy3TxYkF3mipEyyXp9VU4ofHmsBs0/wqwe10D7GcFGfm2XQmc3xttN
	 H6dRVueICdIytGXs6ngnPoNayOj0F6Im9m3+eC134q5sRZrim4Vg1xixu+ArxxxgyQHwP
	 Y90ajipTRI1R+w1hHSKb99cB9Rpc9YqBBeDljbs1PufZkfnxzupByxNrbQxblkJJOzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gx6IAGUhIBTgYnVBk5xC30b8qvjEY8GpKnypWNAZ4L4=;
	b=KyvrFKE838eMHGunR+HAGZ7e61R7LlYqtR1aP3f/rlbG0gGfiEXrkHt3Z2p3lktQUdNG
	 Ca4RCfK8Z9Dja/94Dafb4c/70PZ/y3LwGqdZUglw48PoRsLaXLX0YOZBpyEVztFxhH8PP
	 FPZh6FJeoPUK67cYkn4OVxYLb72hB5gzb0bhYuaNlyHUaMi0eJr0QdAEMril7x1jINagV
	 kSeLr2DAvpvU8J6eqVutTnsvpAJ2sxCofudbWX+hhOBzs4jBOGbG3YbKkv3ISHoKnHcnG
	 LEv6W3IN8KaqlQPUIOFFqewQOazuDkxDpPCrPWsJ6arPfCsJLx0CMWC4coJgklgql8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="h+m/q6w/";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAFB760A2614
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 10:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAFB760A2614
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h+m/q6w/
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-491971ac844so11175717f8f.2
        for <linux-crypto@vger.kernel.org>; Wed, 02 Dec 2026 02:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206072; x=1796810872; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gx6IAGUhIBTgYnVBk5xC30b8qvjEY8GpKnypWNAZ4L4=;
        b=h+m/q6w/ssAD65pAgZnesQEgh4OSUWTlZQk8Q9GNFrkf1EWTcwThUtnTW4P8MS6wOj
         Q8MKPH7bs7dpED05FfB6A168Tmafn/D8+ygPq7sVJ58NryJhqI/wogLV1S6baR3dBL+n
         3hG+1hNwLQnBDI0n5ypua6Q+A9idw2DiJfGRoxnVbtUpDqFyWrdG6lQsfPY6AK2fpp8W
         T365fNRPXZZtmQ37Yt06URAGZVOnJS+H4WJFy02/+ltRMSL3fTrRNl0anmeZtdYOtzS5
         HI3B1/A9zGPDSkuhDpimmBOq/DQIeOrB+SJ5KCKrXfk5Ebe0wyn2gg+ubSemq10PuHOG
         AoGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206072; x=1796810872;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gx6IAGUhIBTgYnVBk5xC30b8qvjEY8GpKnypWNAZ4L4=;
        b=2BGpdujWnXnxvaCmyAD2Yeocppbfrh/2GJk5GMy2IOZNUQqf6ZxX3sThoQEkphDPCO
         M22qsmhXVHZWx0qqZ4wWFQii5bcrGaTiOM6EjK0EEO5Vln5C2PTqUZNPmKMwJm0MdZCR
         Mm7sA+KwwVcsmJcvh7onv0Qu5VXFfu46ey9i8h9+YHfiLiEcFDR6ZcJ9Snv2dUjQAwbh
         aMb3s2k26Zhmsqx0KwpeGlPxf275Y3+0ZIihjEqwfy4Z0FFd/Bj92ILMN29ejONKHN3A
         rQix0dXelJmuh4blW3Ody8TJhibIS6Fj7YsVAiTc6g7/KzALSMYGAo7GF8ikjbw1kL97
         FIGQ==
X-Gm-Message-State: APuU4Z8LVNNyFJjKjQPxVDUr+bnWDSa4B7AJ11XzZGiH7jObxkykt6eg
	jmyF+NG7Z5+HMsBgL4td56sHHPUTPQ3vt5QiERwRgMRlKGtrx9iINBA0
X-Gm-Gg: AZFdTZc8mJQdfH096ijuvkWk7zew2s1n4RInrHsNOBlGFzBZeFbVqBg1cYzaFy/N/mo
	FnJbZij8zCVWW1ak2SS4SCefKdSdU5VFes4BzsSqzVgrzwvJoXUw0/vmFkU2UZb6XUE8Ej1Lko0
	1uCKK96vD7+rb5uL0ONdcnR+a4ULBIB1EHyeZ8+ymVchgfnrA/CC3Xfbbs9eJ/gV7UwnC4ZEVR0
	LFUnl/RFJtzMgPv3llf/DDONlb/giWzavMFWmKlXJvuP8J9MOOyAeUowDii/5sVi56HTuKUTi7x
	RdAsFVcKvOYm8JwjbJmtByzDfQjo7g/txNfkqZjB2I3/9Q9Gcl8beKo3Oh66VbAGR/bEy4t8Apf
	PkLMDDaG8vrZE0QTZuwGwkD88iiaragjaO7Z4P6ykBM2CwOa1qHr2rxpE/NSXVVDctzEvJQ30hn
	6uuuE2FH73hVTN3DV5SSFwZ2TdbA3LowKKEWBi73kAsLy18ezdlLcmQW1OI7jMoL+MKJ8n980ra
	75llMpkqeNtYNaI1XLzITe4zoc2r+bNK9z8trjOUjiQvej3qO2tEuoRHXHlNgrxBF8kIRYbmpQM
	C4G8MTnIwxkctwgoZJmhXA5fWp1WcMgvuNdCMlhTGq6Diw==
X-Received: by 2002:a05:6000:470c:b0:4a7:557:fc0 with SMTP id ffacd0b85a97d-4abb225fb4bmr75333173f8f.32.1796206071949;
        Wed, 02 Dec 2026 02:07:51 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:50 -0800 (PST)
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
	Conor Dooley <conor+dt@kernel.org>,
	Alexey Romanov <romanov.alexey2000@gmail.com>,
	Jose Nieto <jnieto.alaber@gmail.com>
Subject: [PATCH v15 15/35] crypto: amlogic - Add support for G12-series
Date: Wed,  2 Dec 2026 11:06:54 +0100
Message-ID: <20261202100714.115460-16-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202100714.115460-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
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

From: Alexey Romanov <romanov.alexey2000@gmail.com>

Tested via tcrypt module and with custom tests.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-core.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index f530e238812e..0fb0da20e06b 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -282,11 +282,23 @@ static const struct meson_pdata meson_gxl_pdata = {
 	.support_192bit_key = true,
 };
 
+static const struct meson_pdata meson_g12a_pdata = {
+	.descs_reg = 0x0,
+	.status_reg = 0x8,
+	.setup_desc_cnt = 1,
+	.hasher_supported = true,
+	.support_192bit_key = false,
+};
+
 static const struct of_device_id meson_crypto_of_match_table[] = {
 	{
 		.compatible = "amlogic,gxl-crypto",
 		.data = &meson_gxl_pdata,
 	},
+	{
+		.compatible = "amlogic,g12a-crypto",
+		.data = &meson_g12a_pdata,
+	},
 	{},
 };
 MODULE_DEVICE_TABLE(of, meson_crypto_of_match_table);
-- 
2.47.3

