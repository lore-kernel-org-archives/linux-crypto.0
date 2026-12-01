Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130782;
	b=m4yXod/L443o8SV55Ew7RUYEUwxnxwR++ZvRz+gNEiIfxLFTeusLQCFJHkFt8qlXV1oS
	 cr11yC6+zO2CTSme+LLmq7dyHBfq1b6LqX2sRon2L10h0g2tMqQmdXz50zRYJuNBIdGBa
	 67Pi5lQVGCL2xUHyMQGnX2fHpLD4JN5R7dzGyBKZnvWAxQlB0nOLC0rt/wv6raczIniLR
	 Dcm/JSDIwE/cJFbI1uYPDkDbPbuzIrpEFw4JwitCNT7j89Z/ilslIrO4XSmRuhCtVudyi
	 aYXRthITpATVkoUX0g65YVBDLh0GCxds+y3w/Fpbfpmc3HKsIYV+RJV/fFMWltuXYcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=M/GqzrnidV8m3ZSchdyQfuXxIxZxldiU7FZM0Sv5tO0=;
	b=LCscTOoOjo9ngFEr6ndoFrKGQ7AyW4IZvAmR6M56YW8tchOh83+TIFiHCys500g9NWfY
	 bdflMZOFXXGgLecWey1UwAyHdlmY/WpALnUoKHUOcGLY5lGZbb45Zr1f9z3fbUTx/oAda
	 2xDP6ECBGXB5shayUEVkzjW9SlXi8aoNLTPgHZKiWmVz5LZvnOC0rn9qBE0KhK7o+Kb7j
	 483VRkv85Q+USccvbM1FZ/H5d1pblSs2K8xbdq90YWwTZ4k8es9fC2c4mRE+W8YCNzcZV
	 ds+zEH+6T/cYqUrNLtgaEiVSRKX/9Ce5t1IIOBc/5+mCgqL+St8cGO6l0+x2rNsdNOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EbmlYWE0;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EED19606A33A
	for <linux-crypto@vger.kernel.org>; Tue,  1 Dec 2026 13:13:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EED19606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EbmlYWE0
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a56e05568aso26996575e9.1
        for <linux-crypto@vger.kernel.org>; Tue, 01 Dec 2026 05:13:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796130780; x=1796735580; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=M/GqzrnidV8m3ZSchdyQfuXxIxZxldiU7FZM0Sv5tO0=;
        b=EbmlYWE0v1kWaOJ6xTtbfotS47PznYJ9m2laxfvqtmWXc9BboQUke+RWa80gUkGoOU
         PY51IpJYzCdBgy3YCj/oBf9MrKehJm+U+w/Q2PA+rNnRMmBDESh/H5eZL1FQSG9GvH4y
         yZxtqfayA/gir9uK6HvzHtCggHcXZUO9HKFdiG6YUFlBkt5fW8zudGde1UHSAJHQKD4Q
         Vt4d7XXe/3eRSdqqqWsLLxHFdoETBGoHTBXpkFz46wZhKj3NwicAW3a9sPzGyV//uxmn
         /1xxDPxKFVYDdB+sxSKJ1N/fD52tAezUrA/hu3oeoHyEWQX2CaUpx/uCQcKoBsDzdj2f
         w22g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130780; x=1796735580;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M/GqzrnidV8m3ZSchdyQfuXxIxZxldiU7FZM0Sv5tO0=;
        b=MFYtaTO+17yTK1ezG3B2xGOCn/kklGz6TGgG+mv//XureziKzdFrn1qzodttVJWn2Q
         6Odjg9Tk+9u4wHy7w22ERXzj6uEJ8Nusm7jIRJi1dc3QW21d+Q61uSSh4ekNZ0TZ7rpG
         YzfLy7o7GZ29fTDj7mwONecJFW413Qfuu0KV+nWJJsTbrsFtUN8dJVBvfu0Uf0qgUzED
         86aTHXdH8FS0TeOf0Y+sgbU3SkR2tyFYxsrJNSYbNxSPhy2jZUf3I6/uXWfwAcDK8/fc
         YQ4+U1XVZ/DiyLt00j4HtghhO9fU0KBwUqmFEir9j0gtcgd3qqwJhUf6C+ShNGOShbAJ
         qdog==
X-Forwarded-Encrypted: i=1; AL+hErGa9AOKlWT8Qyjf/Vbw3UCSrVQ3uiNZH9QP1YhiGytJzfn1VXktE31tGJeCRy+YJ24Z1Obyzm0PPL4fpxU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/zMZSyCsly/KSSKtQbKBad+8q03Sw2QCsFgyVMQpeUnLnUq1IA
	AWwjHBmmEx7YhBE2dxY/zW7Hwdc9R4VJ9DNndZVL5Axa3bs2zHp7jRBw
X-Gm-Gg: AZFdTZeqi+NaVhyAvSEWS0YHZKCTdFb+51JZtagBSczD1kufKbwMEag3+1UDnC61WKq
	b8EDP71rfdZApFSemBB1YJLb5HZi7i2BDahrzDzKYcvA2Oe9A0glXGmazTiVW8KUk7su8lQT/Ch
	2YHwWrfMYG8S5tPkrh1faEQHH3M1YYa7ozc31CWzQOK8m4pD3ItLQPIxPdC9SREVY5eJ0wmEAQS
	mKyFHZRRfZ6zav8GnacLqGPF6Gw21LSqWgYP6bl4KttwjzPRMrFGnLusufu+E5Abe+WZg2/IpV2
	xiJrEagu8wG2gbudSswDdaZjXt9ZoFTxXzL32U4M6zkPWIzTxzLlyuD+6X6SOVEIGc3WYc8nlWs
	7J8cLd4thpUqYhAikLjVFJX2uKsnp0mFE84JZgLQN3BDSHbsFcKgLLAiDnEDkp0eXAkCE4qpWKV
	U38TDcvg7NMoJngyI3d63yZKEOJPn/2Bp3Gs3RY6hWyJO93007D1rELBq3qVtL+ifB04cKevY1x
	TVCUNXUUbMUoCVDATwrPyap4kKS5hqAdQfkErC93LRMuWkgmDNXyI3n3nSSBhleFQK50ahgyAz1
	nwI2BYLsS8rtb5IOe0LWzdPv7aemA/vpSxXFA13tkVNlZKCbpLATiep9AY8KvBa4buV5n3TDVSw
	7TF7cTL31MLwsP69SrGY=
X-Received: by 2002:a05:600c:828e:b0:4bb:7ad9:2f22 with SMTP id 5b1f17b1804b1-4bb887853e1mr684400375e9.0.1796130780210;
        Tue, 01 Dec 2026 05:13:00 -0800 (PST)
Received: from thomas-precision3591.paris.inria.fr (wifi-pro-83-006.paris.inria.fr. [128.93.83.6])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9846sm1173613915e9.11.2026.12.01.05.12.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:12:59 -0800 (PST)
From: Thomas Fourier <fourier.thomas@gmail.com>
To: 
Cc: Thomas Fourier <fourier.thomas@gmail.com>,
	Akhil R <akhilrajeev@nvidia.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	linux-crypto@vger.kernel.org (open list:CRYPTO API),
	linux-tegra@vger.kernel.org (open list:TEGRA ARCHITECTURE SUPPORT)
Subject: [PATCH v2] crypto: tegra - Fix dma_free_coherent() size in tegra_sha_do_init()
Date: Tue,  1 Dec 2026 14:09:29 +0100
Message-ID: <20261201130951.77541-2-fourier.thomas@gmail.com>
X-Mailer: git-send-email 2.53.0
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

tegra_sha_do_init() allocates residue.buf with rctx->blk_size bytes, but
when allocating intr_res fails it frees the buffer with
rctx->residue.size, which has just been set to 0. This could leave the
buffer DMA-mapped.

Free the residue buffer with rctx->blk_size.

Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
Fixes: ff4b7df0b511 ("crypto: tegra - Fix HASH intermediate result handling")
---
v1->v2:
  - Remove changes to eastwood driver that was erroneously included

 drivers/crypto/tegra/tegra-se-hash.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/crypto/tegra/tegra-se-hash.c b/drivers/crypto/tegra/tegra-se-hash.c
index 23d549801612..8a76df20eb95 100644
--- a/drivers/crypto/tegra/tegra-se-hash.c
+++ b/drivers/crypto/tegra/tegra-se-hash.c
@@ -387,7 +387,7 @@ static int tegra_sha_do_init(struct ahash_request *req)
 	return 0;
 
 intr_res_fail:
-	dma_free_coherent(se->dev, rctx->residue.size, rctx->residue.buf,
+	dma_free_coherent(se->dev, rctx->blk_size, rctx->residue.buf,
 			  rctx->residue.addr);
 resbuf_fail:
 	dma_free_coherent(se->dev, rctx->digest.size, rctx->digest.buf,
-- 
2.53.0

