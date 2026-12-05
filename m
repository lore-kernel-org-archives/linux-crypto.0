Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796435799;
	b=wDo/ZNt7ogAXGfjJnIs+LO3rBjzdHjF7IQePB6C67hpZVHCqFPBhcm4dpFnqObP/KI2x
	 MPyR2pdk2d0+jRrOaRtNwWquPaHMeHBIfyLfz0BI0qOBHdcF3hexfAeFcTI8D2CXVLI2o
	 8CUZiLLI+NwQNvxBV0vhu8HBAa3A1uk/cWJhzi5a7eZMve7NIJFVrnOxSPIXZE3LS5dli
	 N9rykHZ+VBuZhAmk/6NPrxcDT/923zftezaoNXkEqJjV0DU4X47zP4FrRE9beaE0S/wR8
	 ZTFqeFBkSl5EbyskamSPOYUa8keq4iPExfPgPgf1QCKjF49klLBj1ECLeFR1b0JRSGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796435799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=E5xL6f8cEPskyReXLV7UpVCsM/OWROtXCD2SJXmC/yQ=;
	b=lMpqq4ETJPO1Qzn9NA8jNh9IwI9YQkKUfevT+tyBgzzkuiNPLz3jOKFqXC9PjL0lnQpd
	 Aee63FXVZ8+/bAmJ4Q2XfF64Q15Y4d6Jvwo28vhxlOv+DbNIMzxUCY984ul9c1XR2DPHT
	 d9GDMzJ2qD0cn1sp595ORrzCKkIKkjth4zrfjTrV0TX6J/JOo0aF2uLUXUNTepuk21kms
	 LpV/H9EL0zhzPUeQrnTaH2MJwu2skRy2nC1daZztRHM/Ylk0TVdiJkhwZEYLt6Nqh/75B
	 oPSR/g5WJWtALO1Jr6IFTuYgCfx0euRoZSE+jD3E833rTEqF1mmQnJ9WTHPHOEKrkeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E01L9pjs;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C78B606A322
	for <linux-crypto@vger.kernel.org>; Sat,  5 Dec 2026 01:56:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C78B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E01L9pjs
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f03920c477so14391885ad.2
        for <linux-crypto@vger.kernel.org>; Fri, 04 Dec 2026 17:56:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796435799; x=1797040599; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=E5xL6f8cEPskyReXLV7UpVCsM/OWROtXCD2SJXmC/yQ=;
        b=E01L9pjsJo3oF5Gf8qHRjbHYhrmlhwjG2H1KghfCTJKzeBkw9C0mD4Qcd+YiIdBqep
         wMN1I+zKsUfmRvrOU1x+jkoUB/AeGaDizq4HbrUOHjdqfGRODi2aUrin8QpJHDwYELRM
         kGV6n1+hr7P+DUDC5yLH46vHnMVJd2Y14tBOIO/VPv46+BKubA5L8dXe5uduOOLE+Z7R
         hvmhkSVPZb87cc6jD6rvEeMRScWUAWnmONaRXnCyIHkle/V5P/tDyApwFgNBpaLqu/Xq
         GtVghLdVZuez8dvHCAxJ1r3i/xHSBeVDvZTtVCU2FJd4l16LRUJtEkGyLodHqgwegZaa
         uyag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796435799; x=1797040599;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E5xL6f8cEPskyReXLV7UpVCsM/OWROtXCD2SJXmC/yQ=;
        b=wnBL88lrH9uqcPnzpaufFI9hiT+pOmhyfvuqoB0EaQJjmGEROsnX13ZVpHjcZO8qhn
         /VjCDug29AdP4a+Vvk0u+8ay+msfdLrf+ujAxAeA6O56DkEtk8/1s/ruJdnspgbbFyrZ
         +ZVIFFbeHWdqKddI5TnpiIT94FTwqRForRUuf6rkHGJGnVBYc822rY66rVE6+AG8PeBq
         Y5tbprj1uQ+hNRqKmqNjHkvmcabiky3czq0IRuQgA2AoxSdGVLUAoBL624N28dFnFdey
         Z5fhk2QLdTIFB892swpUFCSKSgN0ZcudXH4pTj21PrQWVF9SoD8rfr6cLWSfhc6t7/ts
         x2Dw==
X-Gm-Message-State: AB4q+uF6dLOrjAbin3D+ZQxhh2dbT7HRnVV0FoL+0lX1JzTpD84Hvn/H
	woKNa44jZIWZu1W2Sk9DvP11iD1+ZeUMKYR2onyLKQST39X+sZjMMAus04xhUCZwdaI=
X-Gm-Gg: AZFdTZcC1SvMtMa1o3CuEGVpkX9yCk8bfu4wQ6YtqvMpj8NUrb0QqzQtMd7YXzLs6rD
	+w4QRRSw6FTAGOfqjiXBLc+fG+s+LuKyVxIuGu8elnOVq7C78ZCM81xBagkkZmabZfGIO3MxX0M
	1cu67nCheyudGUJwJ3PdAGwK+Ysvi5isO+cjy/QiQaUIa9n6UzNcLhjF8r5eWGttNuPRQZ9qT6A
	yxCUCZ+2ji1lUiYH2w10o9aC7t59LzOb4+uthCJanVmjWzR1L3nOO44t+nGW2r1ifCbACHMpyCm
	QY+xbUXbJTJMT8uVZSjYOmfGS6JyzfTzhcs7mLlR2guDcNW2HPFh9Zy/IRoptbadjU+VD8+GrQu
	QKbCblhjoHmHLWiXKIIp62UvEyB3FZw9qb1aoUOtN8DuBfISKSLwUWZDXMngHB/9pLHh99Ntymp
	aLBQmuNvG9LMFTdaVXoMiS0wh9BPJBVHRvZlgIKOKt0AcHfeSzBjow5aNhdIt3FKd4LLbGOkrIp
	q929v+eKrFAbFPeZTf5r/S0u8Lh3Imzyg+SAoJLZ1rVX1a9MkwmrN3nMhqhWzweE5O0Rk/yeWHm
	3v2eTYuFDHDVu43860lSjcG933hB1v7s9AHj7JehYYORPte8U6rf/g==
X-Received: by 2002:a17:90b:4c4d:b0:3a8:59d3:5317 with SMTP id 98e67ed59e1d1-3b5e067af58mr3229544a91.32.1796435798468;
        Fri, 04 Dec 2026 17:56:38 -0800 (PST)
Received: from dell (pdf8686c5.kngwnt01.ap.so-net.ne.jp. [223.134.134.197])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm12056097a91.0.2026.12.04.17.56.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 17:56:38 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] crypto: crypto4xx - fix double-free in crypto4xx_destroy_pdr()
Date: Sat,  5 Dec 2026 09:56:33 +0800
Message-ID: <20261205015633.1478657-1-0xbeac@gmail.com>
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

In crypto4xx_build_pdr(), if kzalloc_objs() fails for dev->pdr_uinfo,
the error path frees dev->pdr via dma_free_coherent() and returns
-ENOMEM without clearing dev->pdr to NULL.

Its sole caller, crypto4xx_probe(), jumps to err_build_sdr: on error
and invokes crypto4xx_destroy_pdr(), which checks if (dev->pdr) and
frees the same coherent DMA buffer a second time:

  DMA-API: crypto4xx: device driver tries to free DMA memory it has not allocated
  Call Trace:
   check_unmap
   debug_dma_free_coherent
   dma_free_attrs
   crypto4xx_destroy_pdr
   crypto4xx_probe

  Trying to vunmap() nonexistent vm area
  Call Trace:
   vunmap
   dma_direct_free
   crypto4xx_destroy_pdr
   crypto4xx_probe

Remove the redundant dma_free_coherent() call in crypto4xx_build_pdr()
so all PDR cleanup is handled uniformly by crypto4xx_destroy_pdr() on
probe error, matching commit 746c908c4d72 ("crypto: crypto4xx - fix
double-free in crypto4xx_destroy_sdr").

Fixes: 5d59ad6eea82 ("crypto: crypto4xx - fix crypto4xx_build_pdr, crypto4xx_build_sdr leak")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Cross-compiled for PowerPC 44x (ARCH=powerpc) with W=1 (0 warnings) and
verified on v7.4-rc5 in QEMU sam460ex (canyonlands.dtb) with
CONFIG_KASAN=y, CONFIG_DMA_API_DEBUG=y, and fail_page_alloc injected on
dev->pdr_uinfo allocation: before the fix, probing fails with DMA-API
and vunmap double-free warnings in crypto4xx_destroy_pdr(); after the
fix, 10/10 failed probe iterations return -ENOMEM cleanly with 0 errors
or warnings.

 drivers/crypto/amcc/crypto4xx_core.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/drivers/crypto/amcc/crypto4xx_core.c b/drivers/crypto/amcc/crypto4xx_core.c
index 5b5b76882..83f9938e7 100644
--- a/drivers/crypto/amcc/crypto4xx_core.c
+++ b/drivers/crypto/amcc/crypto4xx_core.c
@@ -172,13 +172,8 @@ static u32 crypto4xx_build_pdr(struct crypto4xx_device *dev)
 		return -ENOMEM;
 
 	dev->pdr_uinfo = kzalloc_objs(struct pd_uinfo, PPC4XX_NUM_PD);
-	if (!dev->pdr_uinfo) {
-		dma_free_coherent(dev->core_dev->device,
-				  sizeof(struct ce_pd) * PPC4XX_NUM_PD,
-				  dev->pdr,
-				  dev->pdr_pa);
+	if (!dev->pdr_uinfo)
 		return -ENOMEM;
-	}
 	dev->shadow_sa_pool = dma_alloc_coherent(dev->core_dev->device,
 				   sizeof(union shadow_sa_buf) * PPC4XX_NUM_PD,
 				   &dev->shadow_sa_pool_pa,
-- 
2.53.0
