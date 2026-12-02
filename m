Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206077;
	b=2tkC49uWoWVh1eLEeoUtmG38YwyOGsJ9jMAoFMx6v/S+aqTnNkSS7V8STxrlrbQBdgp+
	 ZjvoPdbf+xPu9wvW4QxS3BeHPO1XzN84E7mgb+nsr9IRIhoXavPZlzGZaF1KyU7yIsRwH
	 QMTU8Lg2ZCK1HsVzxiZUE5WlI/5SVudJ/VUpXHzxnWF1DSMbm8/7HUXbKfP9GpobKAosm
	 Tuw1w1p/Qda4ZVaUbrpOxD2uKFMuLdXRvJuGnt26Q01YVDn3l7pu9zqeci+DQkk41IUZu
	 vmDx89ztn0MCvBNULFd5hKQGL+Hor+MN2N+xkPuX8mBmZyrJBAthymVWyirVDWUwPDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GJfn2kqjMbSnbyHjizZbG6xy/5ffyF+/P5tuT1PxlIc=;
	b=HhyZMzordQG0ikrfG1qlYiG57XW1dSfRfW8J+0qr39QmGCoq+ADsX/s5gdu0SB080xZZ
	 ADWFUZb2g5kWfIqHqaEBf1SLVbC6f5JMrsA04IoyF4Fd4m1YhBvCQ9u15Q7LOi10hniCG
	 aRZ7Q13Wl14BeyWgz0gjyLv+SCWiaZUJXzI4aPOlSZBLwDrlrMA2SL/symtNPyplZij1L
	 pKYEuJ9CBODJ+bLL2tR8ialrcZMd0yjJRyDuze8JFYvtZaBRUjwQZmS5eKaSYMdqnxMD3
	 fEBa8Mlm34ISsMpxn2ZP9r4MYwXX12QMzHSXMiA9b49c4c2PXXIUoM4nOle/a4R1cvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aj6nMlcr;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B394160A5BCD
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 10:07:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B394160A5BCD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aj6nMlcr
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4aa5833c263so12270562f8f.2
        for <linux-crypto@vger.kernel.org>; Wed, 02 Dec 2026 02:07:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206075; x=1796810875; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GJfn2kqjMbSnbyHjizZbG6xy/5ffyF+/P5tuT1PxlIc=;
        b=Aj6nMlcrIWqkjV7i3AfGVLmnu1JhlRvjgYCBYLsWWpH9BOz6+Z4WMkuo9J1FSpyXrL
         7MbGZazfu73/2WweKhmmIyewQQ7ZyqLOPuymAwMzI6Y4GCT2KGgSdmdzjYQxn8xGno0w
         /xi4c+cvnCvIgBkoFX0VYTdei/WfPg5l7xZ5uIMhc8P2Ld+tLSTGwNWD4FJCn+xvwl42
         kRvIEYLb4tqBcXZdldOo2ghPQBxUnUwzZSPHjRVHWdML0gTR8T05v+7L+KtX0NqZAR3a
         LgTnHf82AaoXAffr3caf2bG9kSsVp/GDtrOSYAlGQEnG9USeDbNuZ6Ad25MRAL9umcVF
         CTXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206075; x=1796810875;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GJfn2kqjMbSnbyHjizZbG6xy/5ffyF+/P5tuT1PxlIc=;
        b=Q6OX97Jt4QseYQ+iRRGn2TkXnAnA0Dz6If/f3YqZld24cGU2sj9WEDQKJ28wUfRF7+
         d7tuELmqkSqJm2eraVssEsA7qnD9Byn38q9d1//LOTyQnShqydLwlSI2jVvtNmWu1LnC
         +rMT4ubGvKwvLbdoUpSXuG1ZjvqAGDIokDoSiiIC3lqKHM/g1MNbaEqE0PzQrszZ1F3i
         ZGEeNuE1PVKQbVSRjDYEMG7Bp0tWjnuVsQ+J4rj4kVQYIh3YrVqr7iGIpn2MctZgcNVm
         AWOaRxId/ztePvoamknqwmEmlRjaqbBdpk2B892sMaUrWRLT5BltGRo/hrD+iB0NzMV8
         wIwg==
X-Gm-Message-State: APuU4Z9HDGjqqTh3IUtR7kZIyI30zEtrw4SRpmo8S3FvUtkiNw7957/O
	0ZG3ZD73F1obNJIi06Z50NnxfvTd5S/WD5qR5ficX8RrmvlDiQSXwo2a
X-Gm-Gg: AZFdTZdSFFShXsRxXJCIXy8JwdrLFkk6trb48aivAC2xNxNkG1lwh8yADBB1nvTimgj
	ITJnLelZT7RGdEid9MNnUCAmuNr68ohaMMaAwLH9UhPcrFz18XsT2Kj9tVPfsZ7/tsgcDgDlbnP
	KGVUaAVLT2uGaD7eAJO2ftTGdNcAL4RTrzJTfPtvaXax6sdQ7El9lDgg7vzzQSVs9cuRJFP6YDS
	pIBNM1loHd0RrtUBd+MRtrFj0mNVrStYjc+IT20iU6c8lkxciEiUvDEbVXECwtYybH3lNANTrRR
	oNq/YfS7ZKAyDeNwmgflEAJGCOEL2RRuBEnnV9cepRayJUvtK/aabt/xZKF+UrJC3mALzGO4vpZ
	ZgLUIiDDH32yVsFRwGGDzysD6QW64hFwpLnBxLd/Cih3MfJ3nvc27zsNFa1vAMcxusbTZGTTKAo
	9z4zjUVBGT9LLDgGJ/jH2U9Kbt7sFXuhU/KMIukH+qL+TqU329pdqjBO7QCQ5gO64rPG+1QM/aG
	8XIuPFsMtsmp+jHZelYA9oLkTQyOQJIKemdGjEQG+a/U1HyrowjjPoSf2hZEbLVuY954rhi3Vm5
	Q/lPb69C+2JDfx8kKSJYYtDLSiaOFxq1kUcoWOi05j4Y4g==
X-Received: by 2002:a05:6000:45c7:b0:49d:7da6:7d4a with SMTP id ffacd0b85a97d-4abb3956500mr50381566f8f.34.1796206075036;
        Wed, 02 Dec 2026 02:07:55 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:53 -0800 (PST)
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
Subject: [PATCH v15 17/35] crypto: amlogic - Add support for A1-series
Date: Wed,  2 Dec 2026 11:06:56 +0100
Message-ID: <20261202100714.115460-18-jnieto.alaber@gmail.com>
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

This platform data also can be used for S4 as fallback.
Tested via tcrypt module and with custom tests.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-core.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index 08d89db14788..3a6bac10bb04 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -298,6 +298,14 @@ static const struct meson_pdata meson_axg_pdata = {
 	.support_192bit_key = true,
 };
 
+static const struct meson_pdata meson_a1_pdata = {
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
@@ -311,6 +319,14 @@ static const struct of_device_id meson_crypto_of_match_table[] = {
 		.compatible = "amlogic,axg-crypto",
 		.data = &meson_axg_pdata,
 	},
+	{
+		.compatible = "amlogic,a1-crypto",
+		.data = &meson_a1_pdata,
+	},
+	{
+		.compatible = "amlogic,s4-crypto",
+		.data = &meson_a1_pdata,
+	},
 	{},
 };
 MODULE_DEVICE_TABLE(of, meson_crypto_of_match_table);
-- 
2.47.3

