Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653128;
	b=rXUwDhtWKlg1yBwKiH9h02MFE2qtBb/rNQyAQBXK3flhJGbmat/SdyKTY4fSOHydolFY
	 3Bp9OK7RfZdjQSe81rRBJgh/c9B3l66/W91AgyV3Id4Ru9ZhgKuX8l2IIAWMMJHBGwbZa
	 zwvxT/yZqhbIn0FPoa6UAmvvqmT6GPn6tq1vqWT46Cag1/CFmQ+f+In3rtlG8Lus5xYev
	 CCLDiZnOXuWVu64DkcZVADaYIWktzKKNrQBX6jYjoOW0cBNY20QT0rqXUQlSfOMu/vpgs
	 hBJeCgrWImE9IKkL6kr3QF9Qf2P8QYBPrFeEw6hwmVIRUoQ9fqmKb9CzEYOEgiQojFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8yZ3JQn9UoU2hB49YMdnq6LvLEEelY18YhMgfk9q1Xw=;
	b=XSrZy4Qg/a7rij4Usfr6Hk3P4KVpSPdmrspjaLIJIP23+Kq1sHSqEfVFUyxWRMjO43Od
	 su0jR6Ybw+AU3pa7r40NKGQvzk5RZLKBvgklXSly7ssT5aeEsUhLI9NRS07r4iP2OLuUw
	 L3RQtNfr/xPtXT2Fx2NS+JnkpuHVnnJPKYtclRqxWKlSSyOYeFLs2jeeabSoMetaodNIy
	 pJxo5wkNNFd+r6yk6aGLG4hdboTgxhOq0C1TxtW4Pkkpb548NeCpwZ9XUysl2PGPHt4Mj
	 Yh8+dwh9Qj9d8SUyPbvZQkH/MSpzsh1vqgDkbNAqqVgvqX/1IxMIaCWwZYetCFdQXrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jl++OOJb;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8610B606A684
	for <linux-crypto@vger.kernel.org>; Wed, 30 Dec 2026 17:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8610B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jl++OOJb
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cc758830601so5289861a12.2
        for <linux-crypto@vger.kernel.org>; Wed, 30 Dec 2026 09:52:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798653128; x=1799257928; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8yZ3JQn9UoU2hB49YMdnq6LvLEEelY18YhMgfk9q1Xw=;
        b=jl++OOJbfTHCJvjT+C2xcuxLAH5NFULRt1iwzJUwuBmbc/RFagFzqNQrrIuPoy2ynG
         ZdT3LBapJUffo85niOxon+lhcGVWaLXFaH5tqmmm5ihzXN8b8PNWSDXfA1xcuV2ny+nF
         S4dV4+DT1nGMBd/6iffukCFx68uFy//ZtcXF4ncbDTOLHuOAC4WCtrsoXwHwN4qczOUr
         xQCfATY8ADooIM6AHifkh4uN4UxtD7YlsAY7xlSRiZJWCyzBGFw5FKBKD0KTZtnS9bgq
         jd0pg/KvLUdJ1BBeygNRW1tC6wL8xI46E8KxYedJAlz80ACoYtRlddDTRLz7sEeS0625
         SFKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798653128; x=1799257928;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8yZ3JQn9UoU2hB49YMdnq6LvLEEelY18YhMgfk9q1Xw=;
        b=Wr3BPTttKQjYG4Soyd4ctGxeu3F4hUkrqi4+Z1gqUuszZMUZO2hZjixbS2Zsd7d/FI
         CQZdoKzN2Z1CULos1SDHWVrafx84KzsqWJJ2myPy71ztsLAvhAlOebOIvB6VHr6LC5G9
         E8D/ZUi0Qhee0CIAACMWZ9mu0TYHQUFhkux9PZhq1YAWKS4Kc/CjfjXXPixESeiqBMnm
         DHHWRh0sO+EszKQ2hGuCQNRPd04DSdj3le9kqWY7WpbChp7AJ3baxx27wxjXX1S0q+46
         rd66SwvEhzhtN+VcjoOfK6rJf0tB5LI5Wi+zaOFmgHQsJDQ2zOuLABJNJBcPqpsrnqcp
         wOjg==
X-Forwarded-Encrypted: i=1; AL+hErHI7yKvL/5EvACnNGiPpa9JBHCdop+HEek1ICKYsqOT8CaT2cMXiNNMwi/dZOiie9hz0HuDNKKwiUNgvwc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkUjIWoSpc49cS1oHDtazHRPEi5K535d7BGZ8bpVMM2iT7y/Kr
	aF0x/NkJKe4+m7mHXkMrHnDUCbgc9DrCyL78vOrrkKj2X4uKNvD/kgFS
X-Gm-Gg: AZFdTZe2UpEFXPuzkkeMLelKv3qC8kaw7cg1kgtl3HXE6Oe6LaYaerEOJvoniSrBZE2
	pR2TsOieyBsg0Sna7cahN1L4ESJl3QZb1v/89CAue5Uy0E1CGXw42+7CQKAjo3KKiy1GZENsNZ3
	W+8Cp1NrmpDOToesPcdb3B8pvVVIVxx+i9l2J2+jaheKDKyH5gaTFdRkDUR7wUKAgpfPZ0/QXcn
	OIZxxRkODUqXKQmeNiNRVUYQ/krpWxdoIdSqsXWaeeeFvDSmg8jzqNUBDZDxrSQFnUT13UybanZ
	qTV21kM4/pM9jQnmZ3GubW6ohctxpgQBGpZQzKmu9PP0OtzmH6H/DGlTO+OTUfnCs0YHEJApBZC
	pbjvebPATh13J/ECrXK8H4afqT04AHkF+zxnAfoQCNQwE+BAT97XQneO2kBih5ptcnmdrwzvh7D
	MwHoE3Ak7+5CmBEd+vV5+H41ynO64lSRqsq43tj+m0GhYqeT+XA6tgzHTEcz3tCqVvkgxTiYkge
	KG1VTdrrZ9sPwyNiREq/rrjA+lewt8fI9WYwGBDeRtpuK+Cs/VHHCoU/9yo2w/dLhOmexFVpOfD
	7qRltC5gClwJGfM+ifPcFYVoI8LS3lLGgkU=
X-Received: by 2002:a05:6a21:e081:b0:42e:e47:ee28 with SMTP id adf61e73a8af0-430dd41c110mr24189551637.30.1798653127720;
        Wed, 30 Dec 2026 09:52:07 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm23761849a12.11.2026.12.30.09.52.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:52:07 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Vladimir Zapolskiy <vz@mleia.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: linux-samsung-soc@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] crypto: s5p-sss - free IRQ before killing tasklets and disabling clocks
Date: Thu, 31 Dec 2026 01:52:02 +0800
Message-ID: <20261230175202.1827173-1-0xbeac@gmail.com>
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

s5p_aes_probe() registers s5p_aes_interrupt() with
devm_request_threaded_irq(), so the interrupt remains active until
devres_release_all() runs after s5p_aes_remove() or a failed
s5p_aes_probe() returns.

Both s5p_aes_remove() and s5p_aes_probe()'s error paths call
tasklet_kill() and clk_disable_unprepare() while s5p_aes_interrupt() can
still run. An interrupt arriving after tasklet_kill() or clock shutdown
can access unclocked registers and re-schedule pdata->tasklet or
pdata->hash_tasklet, allowing the tasklet to run after devres frees
pdata and unmaps ioaddr.

Unregister both algorithm sets first and call devm_free_irq() before
tasklet_kill() and clk_disable_unprepare() in s5p_aes_remove() and on
s5p_aes_probe()'s err_algs rollback path.

Fixes: a49e490c7a8a ("crypto: s5p-sss - add S5PV210 advanced crypto engine support")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested on x86_64 gcc 15.2.0 (CONFIG_COMPILE_TEST=y,
  CONFIG_CRYPTO_DEV_S5P=y/m, CONFIG_CRYPTO_DEV_EXYNOS_HASH=y, make W=1,
  0 warnings). Reproduced pre-fix KASAN slab-use-after-free in
  s5p_hash_tasklet_cb and verified 10/10 clean iterations post-fix in
  QEMU with a DT-overlay harness; not tested on physical hardware.

 drivers/crypto/s5p-sss.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/s5p-sss.c b/drivers/crypto/s5p-sss.c
index 43b1482..7dcbf92 100644
--- a/drivers/crypto/s5p-sss.c
+++ b/drivers/crypto/s5p-sss.c
@@ -2271,6 +2271,7 @@ err_hash:
 
 err_algs:
 	crypto_unregister_skciphers(algs, i);
+	devm_free_irq(dev, pdata->irq_fc, pdata);
 	tasklet_kill(&pdata->tasklet);
 	tasklet_kill(&pdata->hash_tasklet);
 
@@ -2289,8 +2290,6 @@ static void s5p_aes_remove(struct platform_device *pdev)
 	struct s5p_aes_dev *pdata = platform_get_drvdata(pdev);
 
 	crypto_unregister_skciphers(algs, ARRAY_SIZE(algs));
-
-	tasklet_kill(&pdata->tasklet);
 	if (pdata->use_hash) {
 		crypto_unregister_ahashes(algs_sha1_md5_sha256,
 					  ARRAY_SIZE(algs_sha1_md5_sha256));
@@ -2298,6 +2297,9 @@ static void s5p_aes_remove(struct platform_device *pdev)
 		pdata->res->end -= 0x300;
 		pdata->use_hash = false;
 	}
+
+	devm_free_irq(&pdev->dev, pdata->irq_fc, pdata);
+	tasklet_kill(&pdata->tasklet);
 	tasklet_kill(&pdata->hash_tasklet);
 
 	clk_disable_unprepare(pdata->pclk);
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

