Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798534110;
	b=VLFYBcGu1O7EJ+1p2oi2cUoa5NZE4SGHyfh0IBcJXHuNlG/KTOxAIYnl4R/FLmqxSb30
	 jW8AD15W2HL6lSUcaK+bpxlCw1hlEb7qI580PvF2B6dA/7B5Snhfk42eKTgTAeSfYIcKa
	 qmrWn1hOUppzz9TeWK3HYamnMmmU9x4Yq6Mr7dNPyI4wssCj1G6phsVCYIzqQB8ymr/JY
	 KPnei8lVyUUR4ftSKj0XiJ83UlrLndLEGrcFQnWnTF7bmvXAW5GMiftD4b77KtHlaEvO8
	 0TKcQE1K2J7DLqbZpll+xS+Vz9Sy7/v7H26yJGADSrQtZ/LI5aLLegjJZ7mtIr/AVAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798534110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jRo8hc5pXUCQIgLG5BC1YRBATTx2/5V9iqi3huUPqps=;
	b=QCgM1dRj4CecWeqJMuj/BV1LQ7MkS5LoKn/I6P90h6OjYugVubTB0NJrieVC3d7CuJ6J
	 ZNzU8xilUxiqzZ6tLz771dGWIRAjWMlTtjTv3M4n1Z9PXOZ7Ien8DKw0gT5B9PqVhMdz1
	 pfYQiC5fZEY4exVdcn1ndb+CvHsV8zYcYUttyU7tUaA3xQVSp51ojAOQtgthGMdQqZjiv
	 lk+5g7vda5nbWpZFufZzwTPfwBgteuWR690ssBNTX9XPr3ivyPmeRHKk5KnUimUsyOU86
	 UBhsjqvnnqVTDt6sKuGN5SF5UHKeuiMzWuVqQYqyAKblGQ+VjSa7WmtGD+IuQVYqBBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=UQDFhsJG;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19ECC606A330
	for <linux-crypto@vger.kernel.org>; Tue, 29 Dec 2026 08:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19ECC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=UQDFhsJG
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f7656669f6so34835015ad.3
        for <linux-crypto@vger.kernel.org>; Tue, 29 Dec 2026 00:48:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798534109; x=1799138909; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jRo8hc5pXUCQIgLG5BC1YRBATTx2/5V9iqi3huUPqps=;
        b=UQDFhsJG2+r1vFglZEHPL9dzwLvyMtT+4esLHnlGDtLCkymCeHKlLfHn1A0GUzl0Ue
         sVJIwzbxTeGjMJfiPRe/pHPLiUCFmOv2PBOh45TJjvtIFmeXxHmBj6EN8s2tX0dGNMf/
         1iuDdCZqFbprh23+BCOT3vXsyd84X2qxSJNBjWw2/BXDbA6/mJ/e14zwVtUrrLVBCbja
         QsWDCKBG9ohlrgoIWTAvsTQhGYXZ+ZCqx0Iof7YtucbAdrPoH1pmqkPtpSddJmjoFZmN
         fzWntmbeYxS1op18uZDSrVuFp8fA31ZehJAJ0HYlraVzaY/8xUVUIT2syWeF3Of1gZKv
         HY9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798534109; x=1799138909;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jRo8hc5pXUCQIgLG5BC1YRBATTx2/5V9iqi3huUPqps=;
        b=bU/FJM3JI+fQGOrEyd40j1oXh7YZoUYMKP1JCdBrHluKEpxfMRkt64+i62wwpbt/xf
         fU2ZWtiAYgFh1sfu0vd79AWE3bqIgwx4Bp1F5A9LdVGaNvgNcYO7m4Wjt63kx6Je9kT/
         HTY89AYGqBtDu1yJVqstxVIWrwMKWQ1fALsicx3BoqYI9XOqWeYzGEpqNzJgaE278Kuf
         DSy/AZp91sF+733Syhi+Z5eMaXyUpVVdOdNUUNrwe3k2eL1F+xh2NJJ9Om0uvf6GdqCa
         FBPjdQofh7LZYrHI+/3HPDgYb/yGAcaxPP9NPkIcL3VjLGdV1xt7U/gHf5k2T6MQ4ogI
         I46w==
X-Forwarded-Encrypted: i=1; AL+hErHmCUoip6WeTHYEe9ugPiRzBgHd7Y9fsvT7jl6nOZAGJZTh8hxN6pI6K7Zq1hjSDo7iy/d41CuQXcTk+I8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHItayjOEaNL3mgdnic3Jbr06Lh2p2CmwFrh12HvModXXhPK4po
	xmS2CgDWtKd045GUKjGw57vAbrmOkPu8ScjPZMN33cCsa7xOQWQ/TbK/oBO32mpan8E=
X-Gm-Gg: AZFdTZfluup3MFP5qTRY/iMSKy736Ix3GLmlqMPtMFczHAXfWsKD4t56Fu3enMZxy99
	DvEPNsSDAQkxZyAXkcJFAJTZjPHgf2Lgv4dhv0gj4bDl5nvt9PO+ARphd2PAOjslMKnkU7DJY/l
	+agOwVxR7jqqUlI3cg5Lm2rMDF1ctRlL68UVdM+eAOEkEa6TVUVHjPBtoPvB5ZgAPvoqKM0kI4i
	TOlVUfCVMqoDJThFrHIm5Hw+Bgx693/I5furHkUVcmt7UmE06V2WsEvrZOvfBd9k7Sw3EVF9Xmm
	UvzulUypEsSEtb04niFfvDems4lJyJ7ywpLTPjbu9KTVv9tx5vx2x3PNRe9TJexW0h9GLdXcve2
	v2vitb+oaTt4dpcWuJGa6sbgsm2IOPxq5F4q5qq5DSyq3FuusjG3Z+sHDS3yW4iXkROt77tWkLw
	hCPwmXsAlQr0bFiZbH0W95FNkd3sUL+4oUbxjMxCZw/z3/4DRxtDaLuWmygs/znggYISEaKgnPc
	4JhoOaC5E9Jny2q4i5TI28K65HqmybpTU3uraRpgvYrOb2iBmTHnbvy9BW0lr4IcubKwWIp//rq
	EQUKckTWNpSN/e9+wID6VuT1HVKJgxK9tjdDGNTCa+rzoiJ46BQVoHg/A/ycGrOSOnae
X-Received: by 2002:a17:903:950:b0:2f7:6c4b:d629 with SMTP id d9443c01a7336-2f7723f39camr166136265ad.70.1798534109464;
        Tue, 29 Dec 2026 00:48:29 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:1264:e140:4d18:9bd3:e16:ab6f])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7c58b880fsm84065465ad.15.2026.12.29.00.48.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 00:48:29 -0800 (PST)
From: Jean-Michel Hautbois <jmhautbois@baylibre.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jose Nieto <jnieto.alaber@gmail.com>,
	Alexey Romanov <romanov.alexey2000@gmail.com>,
	linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jean-Michel Hautbois <jmhautbois@baylibre.com>,
	stable@vger.kernel.org
Subject: [PATCH] crypto: amlogic - Fall back for segments the descriptor cannot hold
Date: Tue, 29 Dec 2026 09:48:19 +0100
Message-ID: <20261229084818.254853-2-jmhautbois@baylibre.com>
X-Mailer: git-send-email 2.47.3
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

The descriptor length field is 17 bits wide, but meson_cipher() writes
the whole segment length into it. From 128 KiB on, the length spills
into the next bits (DESC_LAST from 256 KiB) and the request succeeds
with a truncated or untouched destination: an in-place request returns
its plaintext. Hand such segments to the fallback.

User space cannot reach it: AF_ALG builds its destination page by page,
and cannot select this driver since commit 7524070f26d8 ("crypto:
af_alg - Drop support for off-CPU cryptography").

Found by checking each request against the CPU implementation. On
S905X, cbc and ecb segments of 128 KiB and more mismatched; with this,
all sizes match and the self-tests pass.

Fixes: 48fe583fe541 ("crypto: amlogic - Add crypto accelerator for amlogic GXL")
Cc: stable@vger.kernel.org
Signed-off-by: Jean-Michel Hautbois <jmhautbois@baylibre.com>
---
Jose, Alexey: patch 11/35 of the v15 series [1] fixes this as part of
the rework, by capping each descriptor at DESC_MAXLEN. This patch is
the small fix for stable. It conflicts with 10/35 and 11/35, which add
DESC_MAXLEN next to DESC_LEN and remove the loop it touches: keeping
the series' version resolves it.

[1] https://lore.kernel.org/r/20261202100714.115460-1-jnieto.alaber@gmail.com

 drivers/crypto/amlogic/amlogic-gxl-cipher.c | 4 ++++
 drivers/crypto/amlogic/amlogic-gxl.h        | 1 +
 2 files changed, 5 insertions(+)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index d78815b0547d..3e30a6442c6f 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -8,6 +8,7 @@
  * CBC and ECB mode.
  */
 
+#include <linux/bitfield.h>
 #include <linux/crypto.h>
 #include <linux/delay.h>
 #include <linux/io.h>
@@ -44,6 +45,9 @@ static bool meson_cipher_need_fallback(struct skcipher_request *areq)
 			return true;
 		if (src_sg->length != dst_sg->length)
 			return true;
+		/* The descriptor holds the length on 17 bits */
+		if (!FIELD_FIT(DESC_LEN, src_sg->length))
+			return true;
 		if (!IS_ALIGNED(src_sg->offset, sizeof(u32)))
 			return true;
 		if (!IS_ALIGNED(dst_sg->offset, sizeof(u32)))
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index d68094ffb70a..7c403519a43c 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -26,6 +26,7 @@
 
 #define MAXDESC 64
 
+#define DESC_LEN GENMASK(16, 0)
 #define DESC_LAST BIT(18)
 #define DESC_ENCRYPTION BIT(28)
 #define DESC_OWN BIT(31)

base-commit: b4ad2021a7c1b66188b13649a5b6c10c13dd6f56
-- 
2.47.3

