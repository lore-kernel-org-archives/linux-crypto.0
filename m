Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117901;
	b=Q1gFVhj2DNEbUpw0JidVQNVNUVBb50cWhyXIKUM3wxjz4cLDJ2OvmTtcrLo9GSOKkqTx
	 dlBqQNN25GqcrRx3iyGINoHeK3/kduFxuMaUIvxt7kt9yUPlKz+X4l5fqFYwhogcQ5DHC
	 8dPABSWolAIkxZice02G5c8zlNPTRPOodhqbY6tySiR3Mrp1DRObiLJxHp0J2GU5RvXfp
	 mNUC/P4JBCGCOMSPVsEgrE6FeG2f61UaWjIgVn2Ln8rLQC+yYFseoVuBKx2e4npRdRVtf
	 rRpUjjOytZkEZN60nMUjBUU4UXRNkTEVrgfwmPmqqEKAnBaC26WhveqyNnkbIqgNTYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kT9nOOm7Kg+mvcWR0KskuEnANgvnAPqFoBA4K0kuUXE=;
	b=3aQkvD7VdoXqnnspnrPVkvNW5Rt0t3YBSDhC5tXm/hspJgP+/NKmjW9WW/zsXWlEJUI9
	 53bpRue+18sMaUfEJEP8HnaSuADC5tGuLk6gg6FWeLCAOZwnDHvseDl3+c2f7Fc0JHMjN
	 BLSyvK6D9lSpkGa93xJ+ISrrOt3fEVauZWR1CwYocW5NhqZaiD/0nsIJMPedU5EPLTWrW
	 QOJMG+eQ83oZZ6det57ytqw9myO9id7a6lEexGSy+4YYe8Pl+lKZLmfbsmZIYOzwMgvLa
	 mQ7+KmtIYF69OF2G2ZVVkvLa4JBAUZSlp7mS5ikKia7EMhg/gsVALVrDk2x/0M5j++g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kqMNZcRb;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2628D606A32F
	for <linux-crypto@vger.kernel.org>; Tue,  1 Dec 2026 09:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2628D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kqMNZcRb
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a56e05568aso26543525e9.1
        for <linux-crypto@vger.kernel.org>; Tue, 01 Dec 2026 01:38:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796117900; x=1796722700; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kT9nOOm7Kg+mvcWR0KskuEnANgvnAPqFoBA4K0kuUXE=;
        b=kqMNZcRbBuDZJfFrP1AGfIQesYNQlZzvRQzZhvQeoSIBLrYQcK9RzWBPsWOUZiQ2i9
         uC6UFK1DWsmySYxOFGhRdjRuEfjGEK1212Mb9Mpal1s1MmWXJNYq9k3SzzJq7suWPNCx
         n7uAiyX0Ruz6Bi5i48GNEvN819FwCtqGGbfBWaflqG7ieJHmOM5cwvJLjvLzJbOZojns
         FC7U/49Et7C7a5yKvv7PnFRUqiqcc0n27K1ec1H7db6KVwxT0ZNQXwl4SiBFf41z4m5+
         nxJODF4nwkKe8wtV/x06WxeZ9O+KJkeybAPI0dLNUokYa9/drx64NabInx6QuF+1alpD
         nsow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117900; x=1796722700;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kT9nOOm7Kg+mvcWR0KskuEnANgvnAPqFoBA4K0kuUXE=;
        b=ldHpd4U6tsq8bklEICLNzzPomfyJZa6NjuXGKm0IuFwD7XSpYnkYHvsTg42RtqW82d
         OogYpOqSX/i/fHJLivo2vEZfNqbPpf2lP77yFjnX0bi84Pxa2HFKQZVzjctBxt4u4auH
         xvAo6WQlP+vyApDCiW6MXFeyUkxME7rqtpooXgJHCofNQgZFVNPEIu6y+APu6L+xV4aV
         mBWk2dnGwDxvyfODZ6pcU0PDl/856pjIWvbHZZ7V9sl48QtH4uym0Jkp94Zo0Ks1fHjn
         npCQEfHJFlkuJXKeOFcssbYvxLX2jTpKE5Gabs/lQE2ZTb91DY+tW1+Phs95O9wEez5S
         wu1Q==
X-Forwarded-Encrypted: i=1; AL+hErEk49NPfK6IxYaUpjLVGHwQVzhZrLT/VYrSRqIafG+sXTXdcUYZCOPFoghyc5AbeifM78xoAxEYNJeQKZM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8EWxMQMIdbXsMSPMJ2YHA9l3skoQVX7CBjT9i39w/hcb/TPGjo
	HJ1rzP08IPRdIu+iFLCqONs0t5NXIyhyY70yPiNilWJ768weG1RoIyjr
X-Gm-Gg: AZFdTZepKw4T89quyYJZzLQQ6k7vr8JFq84F1PW+Cev/ShvLASr+dztNFN62lJr5HJt
	BgnZ9Vb8QZ5K/wNrYIrAL5+/gviGPtfpSYne/OwA/dTgmtlMvladAB8S7XeZA/dmWgTjWcsN/LI
	NDMl+v58/3yUAxRilthHWxpylF4AwBn/RT8a8EdwCfmlVHj/f06UcoDLCJl7+Hhi4m/O0Qd1A/1
	/i8z6Gq00i9LiVm+4/SiSIEHq9TmiaQSh5B/Bd6TinQ6TOfdKau3f/S7QEag/p6QOhV+RV2afZ0
	yMW6n2oyQ/Mr9FtaI8i+5zNWZV+qDq5+LAKW5POrM74r/GyncyeF3PrWlgdIeW6sRLU/fqrvXt+
	iUd5y6wfVhdTVe1Z42lsLfzFOqwzvqhye4FnZGXz2ozDHp89PnT64X2DK6zBUPXex9M1JO3LuEH
	JhLDJm9NFhajegqQ3Ibdw0iJp9h5jQEU+pUR5jJmM7Kl3HFnSfbg40N0/UIuCtMUTA1Ff+BIYb4
	WImVXRtPz5ApWIoKhYOMsajxHdO+GwCAerF4UVSPsiLnI7Rc+6UgWcLqXPfQKzHx6gkd5+4x2/Z
	+BieCxmW8BBJVQX1cK41diMj2XUwX8IY5h+5VxxM8jY5ys/oMi8nFKIXN+JC347jphz5swHDZ/B
	n8+65EkS7LrKzoL+x/00=
X-Received: by 2002:a5d:5e01:0:b0:4a8:eed3:770 with SMTP id ffacd0b85a97d-4abb47b25eemr75845024f8f.4.1796117899553;
        Tue, 01 Dec 2026 01:38:19 -0800 (PST)
Received: from thomas-precision3591.paris.inria.fr (wifi-pro-83-006.paris.inria.fr. [128.93.83.6])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab6c61f558sm71768869f8f.58.2026.12.01.01.38.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:38:19 -0800 (PST)
From: Thomas Fourier <fourier.thomas@gmail.com>
To: 
Cc: Thomas Fourier <fourier.thomas@gmail.com>,
	Akhil R <akhilrajeev@nvidia.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Dave Penkler <dpenkler@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?UTF-8?q?Dominik=20Karol=20Pi=C4=85tkowski?= <dominik.karol.piatkowski@protonmail.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	linux-crypto@vger.kernel.org (open list:CRYPTO API),
	linux-tegra@vger.kernel.org (open list:TEGRA ARCHITECTURE SUPPORT),
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH] crypto: tegra - Fix dma_free_coherent() size in tegra_sha_do_init()
Date: Tue,  1 Dec 2026 10:37:08 +0100
Message-ID: <20261201093717.7521-2-fourier.thomas@gmail.com>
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
 drivers/crypto/tegra/tegra-se-hash.c | 2 +-
 drivers/gpib/eastwood/fluke_gpib.c   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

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
diff --git a/drivers/gpib/eastwood/fluke_gpib.c b/drivers/gpib/eastwood/fluke_gpib.c
index 1363f0a1f570..f08a8229aa99 100644
--- a/drivers/gpib/eastwood/fluke_gpib.c
+++ b/drivers/gpib/eastwood/fluke_gpib.c
@@ -585,7 +585,7 @@ static int fluke_dma_read(struct gpib_board *board, u8 *buffer,
 					      DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
 	if (!tx_desc) {
 		dev_err(board->gpib_dev, "failed to allocate dma transmit descriptor\n");
-		dma_unmap_single(NULL, bus_address, length, DMA_FROM_DEVICE);
+		dma_unmap_single(board->dev, bus_address, length, DMA_FROM_DEVICE);
 		return -EIO;
 	}
 	tx_desc->callback = fluke_dma_callback;
-- 
2.53.0

