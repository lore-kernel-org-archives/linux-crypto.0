Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206075;
	b=VCxKLmlcQVHWsTG4vNzuJPB0hKcpzQDsrq+8OcECx6skkY+nJZF5GXZ3PWOZveufbV6y
	 wGLFsTjh9jYQZsF4pYNoY5+9SSgs0TTrH4Ps7bJmkYpUrTWOxwGkqrTVXvQzY5J+qCTis
	 zVDchTwZLT9nzP8y5Q4I2zIU4rDx9wbwVdnAntuone82qF3iYXp4rK/MKuqEp5pMazJf2
	 WZSrzdkuN7WIFlze62f6TIv5SlT2ZKwGeE8UDa2nV5THkZ6AoujCLHF+0pELtVg0UjBQW
	 XbGjSyv5yUTDzImfeizmZ5O/u1leINDJzj52THOc8VFAYx6BwhAFe6OPe7c/M3AyW8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=stnQY5+oTTQf5/BI8TZe3V0BquXUHHmSwEugrMYRy80=;
	b=ZlXji2fE9pnwt9GvgVQWXAom/Hfs9BJfKWE0XtQVQ9K79RmGYRf68SYHo9ORbdcNEJxu
	 VfVi6ZxM+MBfvgY0MwwJP90ZKy0vdE+XK/y2tCV7A8EvvlhMyPP5zprk918HOptocwut0
	 8uBg13g1gR2Yk3QSYVKHRrT9i7G0zVFFdln9lHIQ66D0XJBPQ421hmQBarURSxB8mtWkO
	 Vul07b/u1lXe2SnU29+70VTQrfF2njyvgkcGkHHvclp1xPUWqrOhT2033PGVAxWKht6E+
	 uhyefwf+V8alt3vJwtkHfrEdJHnW4oAFnjXiIpbwdGBIEFoes+LKP1jWhr4ktapezOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b4s2ntyU;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B10460A383A
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 10:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B10460A383A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b4s2ntyU
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-498f5fa5103so7668935f8f.2
        for <linux-crypto@vger.kernel.org>; Wed, 02 Dec 2026 02:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206073; x=1796810873; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=stnQY5+oTTQf5/BI8TZe3V0BquXUHHmSwEugrMYRy80=;
        b=b4s2ntyUATUbXQ7X0GT+LrvosemCJJJkDtOXLHho+WrfqJLCbn7e+TAobmoSoC1fvC
         4ZWRhnJaib9V2v+eX+eNWKmjYvBQ3rcIPY//bHOtQKM1pr+7Yd4ksOxjJka9NwWuMonc
         8oM/hD1jNUuQ0KzeqZnOANvL93ga/70fDMfyNMwrEkKA+4PZzhqblFHN4BsoyMwRYPct
         /Bx/ZB6WCUwpWVb/3Kp8qB0+cMmfacFDHfWrx8u+xC0/AhzNyg3Jn9lHsHqWpMBPY606
         hu9+braBp2kcjD/wVkCx8DyKr6aY/p0bMe5ZINVCyp0Oxbpe1HXEvLruLugV2xE3TfPQ
         ITxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206073; x=1796810873;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=stnQY5+oTTQf5/BI8TZe3V0BquXUHHmSwEugrMYRy80=;
        b=jZ3Ng59Jc4BDR9CWhdj9CGvN1iERSCCnThtHGmhG7KfIF8qHSujIlSLqea1Z5kmYti
         uFFJSGzGbU7KvkAfXpZsAgcZ2lh/7cedcJmGTH831Quje8tcKo+k37penSeDRC2Ad+ox
         NKbhZjaBDzV5/jh8ikPw/ixvCNa4fbdQrgBCqCsoTRbMmDSKSwfJEg0Ze30WHdn/l9NT
         YDRuOjRVq44R3oy+tqvwAkNTDrHc+1oCeslM2NoQvBIo9rM40lnI8p3DfW5KVJgxJJPk
         t03ZhidkCniERktMmxt8FU/qVvn1etsLZkUC0jOTgg5mb+UIn7D1G3gJla4HkV2DVRu9
         SqFw==
X-Gm-Message-State: APuU4Z/+B+B1ZzP2EVsDKO5b31j8BL6ez0EeQ1plJRpZC3sEwVWS04vV
	LjqTQV+sUn/MZBTprFdwDisrzqArKuDonJHM/5KBeGTazvIeJXmj+2Mp
X-Gm-Gg: AZFdTZeFjurzAyoq00m4wf1O+3l/BODSsB5W/LB+a7a5Qb6Yo3oRAhiOH4DfyTYWw4Q
	ycOKC2t2/Wbb2h3ND2+DYBZ/zNdDCRwjN18u28n6cs3bTvtPr2K+Y1kn5ylUDhW+lp0l8aWn3yT
	tst51zHrL1Bad1my1ZtJAs0WaUYegry41fhLIuhOjg9vfz+z/neHlxLaHGr8K0cw7qpJbnOF6Pu
	SsrlRWpQvZwYkUd/+ATNrrb0ufn8swk0FNFWI6g9EwAzaa+Kxdc2XkQkMz1DZyrH/0SVoWLFqwS
	EZIPEP7kaYn4lDD3AcjxkAcLfSFM+kHGK/yZ9DG6oyoMHwtARPQHH6/hPxBQDAB0TuxvnqUHk1/
	Axgy3bcPRdQ9wbQeo2Tg3kwxSjJf6hyEb2ivQLbM6C2OmpXdu9PV1xAPAAhgAOMIbj1HxvSTEdq
	5hE0hbWKVPrHJke9ufu2p7SSY4A0VoBGsmCxBpmzB9BBRDAnonwy7idRPXmZxOEeSquhyGrYPeH
	NTBGrevJdJC/kxgHIRuqb/P2/CbNrL+FqOqs7yMJXaI+yh9T6aHBMHsLad27oCzThbfXF+Yj6Eb
	c+DvYGQWRonwtNJxIPHK/OekFisDoau33OxKxU+cHXLZ/A==
X-Received: by 2002:a05:6000:2383:b0:4a8:8004:5261 with SMTP id ffacd0b85a97d-4abb6d04250mr90832306f8f.44.1796206073197;
        Wed, 02 Dec 2026 02:07:53 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:52 -0800 (PST)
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
Subject: [PATCH v15 16/35] crypto: amlogic - Add support for AXG-series
Date: Wed,  2 Dec 2026 11:06:55 +0100
Message-ID: <20261202100714.115460-17-jnieto.alaber@gmail.com>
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
index 0fb0da20e06b..08d89db14788 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -290,6 +290,14 @@ static const struct meson_pdata meson_g12a_pdata = {
 	.support_192bit_key = false,
 };
 
+static const struct meson_pdata meson_axg_pdata = {
+	.descs_reg = 0x0,
+	.status_reg = 0x8,
+	.setup_desc_cnt = 3,
+	.hasher_supported = true,
+	.support_192bit_key = true,
+};
+
 static const struct of_device_id meson_crypto_of_match_table[] = {
 	{
 		.compatible = "amlogic,gxl-crypto",
@@ -299,6 +307,10 @@ static const struct of_device_id meson_crypto_of_match_table[] = {
 		.compatible = "amlogic,g12a-crypto",
 		.data = &meson_g12a_pdata,
 	},
+	{
+		.compatible = "amlogic,axg-crypto",
+		.data = &meson_axg_pdata,
+	},
 	{},
 };
 MODULE_DEVICE_TABLE(of, meson_crypto_of_match_table);
-- 
2.47.3

