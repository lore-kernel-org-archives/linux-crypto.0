Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644905;
	b=mPByEbSlyAv1ab2Iz7ea8+iXYckgSLvQVX1NLBH1+MPtTkvQ28FxuKzC7qfwop3wrFv8
	 TmP/Z7vdltUPE/1QJdBjxfFM2S5eq103ILKLYsvU+ALwZmVGOZqrx/lkOYgJnEO1L5EqD
	 Z3XX47GZ+BBm8FQ8lEotac3f3ayispClXc0f8qmtz+lUL247I4/1iS+z/F0VNMsG3GTx1
	 hwTaMKXl+AgjjiSTeqVN4V4qRBfkAXv9dKaR8ojSQxok1td/FWT5vX+K3fGAoETWrRoI+
	 FUWI5opqrn/A+Fx6jD75Cie6ihy5ny5ttXzK5C0qM0xwbHj71g8z5ntBy5ht5Bx/xKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3O/huBpQxAoY7EI2sB1sdBZ9DVe5Gk/1WFoj276ZxSo=;
	b=NznG2Gzha+bLNFR4Z8ZRYcX9ud7LIoZmCj6lAptfs+TBgqpvChfuO7BPXqDpjdg4Gipv
	 Ye4T/+Bh7HC73avOl7BwBjTyVZ9cSOpdiyFLUAmxstC+otIwDWiQdo8q1i8GExFaK2jS6
	 VKIJUxxGZBTnfhhvH2+6PhAHrbIralnK1pGSiKO8bX9x9ca5d2F8hzPcLJdRmu7MRsfji
	 T677r21KJnxgfmI8ueA27owIkhhk5Z7iTnoKTtW0kQdlshNPFmKeVp0RuX1XP44drDDPf
	 rFtRln1XEBzYTqqUKjSHfAgbp5SrXhS7WIc2T+30wvBVBHL+eGV5BLr455pjM7JnOTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jxcInnaH;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A89E606A684
	for <linux-crypto@vger.kernel.org>; Wed, 30 Dec 2026 15:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A89E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jxcInnaH
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cc751eddf25so5333601a12.3
        for <linux-crypto@vger.kernel.org>; Wed, 30 Dec 2026 07:35:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798644905; x=1799249705; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3O/huBpQxAoY7EI2sB1sdBZ9DVe5Gk/1WFoj276ZxSo=;
        b=jxcInnaHto9sjMoDq8Hvkso4uz1qR7uPEUq33wjqtr8Tmj+higAPCTZv7aVeCHf/6S
         3xHo8LPLDIC0tRfULayrZzgH7+7VBBHuOzChjXtAhm7X3n2R9Uxi9gn9Taifadkuv8i5
         Vr+4gFE6gVpRAXLHsRLPMj+sC6eFObhu5IUJbWOsRsr8V7LrBUVxbUfsAu9rPcsbn098
         W2kz51IzdDaYm42yta6QbuE4z1y/z8jCleLje9h5bBmM0zp1uSVXQzr7sHTL9jUIV+bu
         LmPwCPQmBiRTpUevlpow2LcVX1X5obkaf/P2VfFzgVF+DyMXoP9Zvd7GHrRl7TtJrrq0
         eohg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798644905; x=1799249705;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3O/huBpQxAoY7EI2sB1sdBZ9DVe5Gk/1WFoj276ZxSo=;
        b=rx866OzDPyXhh7cHENubcWFmqCw24WYm6XsWCXfU6vVm0aESL+vpAxqAku75s1nPsF
         RAxU5lU04925Annmb5W+xTOAo//dwZu/2lA0e63XHwgK+M0prijtETKZzlr8dI1AFjDi
         hibtqA8kDjFCdx9zgUOBIIWn5vGm2Tc5R/D1LOmuauwheZ7WF6jppZWZ2ttC3A5YTfPo
         y0b26Akus2GXvVdSET6f4srWOhLzm+QLreIdys7z3Ud0R8t23qn+Vn0ZlYrfH+CpKiS+
         iJchUxJpgpqOaJNmV1KeEePBhQ4V++CAkyM3Yrw0IkK94IhSYKD+o4x0vior1U6cLFX8
         FzoA==
X-Forwarded-Encrypted: i=1; AL+hErGwUfIn7x1sIkh4JYsrolShnvaH1HP3zDh94uLBr89S+gfHkV68r2ivYEZwM0riA0qGp1f0R0aSOq96vU4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8oqnVpfqb2JBPMbOZw2Mry1T3G0TGT7KYNKxYMpWAJOMQkanS
	QC07Pg9o2PvguSA+DVSMW3ujSlie53Bte+3bgFKhaEITxstaDSG7QYkv
X-Gm-Gg: AZFdTZcgOv3q3y7n91CGROEnBXJMciBjxErFCGD0jsV5Uy1kEZFSza7UoHggsm75cU3
	/zKMn6TX3YinB3HkWRxATs75kWD0hJ13/+tkyjmnf37Y6Ahvu5IcfDRYcSfiwibGcZ8RasUo4se
	U7wD9jdFl25Elj2e334U1nl1It4/ZPRlBpQ3zxvfkLTu77wBg+ulmLq1iUpSjpbRHIOZlxAC4IG
	/gjsNPAuJXgFpI+m9JRSNVAuKSc6k0W73+Qpi4zzYkS21mwjggzNa76pJsYl/JeDePkjZKzkGX0
	xMowWEmFk4L4GqALhfcPIiPgIiP6K+tIVRQjLmpBDBQhA+mVzOyHq60HwFofWX4bCjAq8+YNgwH
	Ybm1Xith0FNPK9YCB4lFALBIOiiIuXCf5bL1SnlMmigyM2pRjZpNNyfDPIxYb2QUb9hNd25rilB
	uUK6jI/XW9W/4v/TrrQvXqg+UY2HxpiWLp5Tyt29s7UjdbDcCL7C5wKq9txNxpq95Kxj+SIM9Wa
	606pVccjDXp7zQ6v3zcNl5qs4bpsq6gi394lu2X4gwLs1WT/o9ZA2qxKKZ0uMP8qAp3CF9veLaz
	DM/GJ4n+i3uQQVRrOBbxyQM3463IaZ7+uqc=
X-Received: by 2002:a17:90a:e70e:b0:3bb:c3a0:bdf9 with SMTP id 98e67ed59e1d1-3bbc3a0bf54mr21044945a91.18.1798644904865;
        Wed, 30 Dec 2026 07:35:04 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ae221f3esm60719630a91.0.2026.12.30.07.35.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:35:04 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Neal Liu <neal_liu@aspeedtech.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-aspeed@lists.ozlabs.org,
	linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH] crypto: aspeed - free IRQ before tasklet_kill() in aspeed_acry_remove()
Date: Wed, 30 Dec 2026 23:34:58 +0800
Message-ID: <20261230153458.1757591-1-0xbeac@gmail.com>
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

aspeed_acry_probe() registers aspeed_acry_irq() via devm_request_irq()
before enabling the clock, initializing done_task, and allocating the
DMA buffer. In aspeed_acry_remove(), crypto_engine_exit() and
tasklet_kill(&acry_dev->done_task) run without freeing acry_dev->irq.

As a result, aspeed_acry_irq() remains active across tasklet_kill(),
dmam_alloc_coherent() teardown, and devm_clk_get_enabled() clock
disable during devres unwinding. An interrupt arriving during removal
or probe error can access unclocked registers and re-schedule
acry_dev->done_task after tasklet_kill(), leading to a use-after-free
after devres releases acry_dev.

Move devm_request_irq() to right before aspeed_acry_register() (after
the clock, crypto engine, tasklet, and DMA buffer are initialized),
kill done_task on late probe failure, and call devm_free_irq() and
tasklet_kill() before crypto_engine_exit() in aspeed_acry_remove().

Fixes: 2f1cf4e50c95 ("crypto: aspeed - Add ACRY RSA driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested on x86_64 gcc 15.2.0 (CONFIG_COMPILE_TEST=y,
  CONFIG_CRYPTO_DEV_ASPEED=y, CONFIG_CRYPTO_DEV_ASPEED_ACRY=y,
  make W=1, 0 warnings). Reproduced pre-fix KASAN use-after-free in
  aspeed_acry_done_task and verified 10/10 clean iterations post-fix
  in QEMU with a DT-overlay harness; not tested on physical hardware.

 drivers/crypto/aspeed/aspeed-acry.c | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/drivers/crypto/aspeed/aspeed-acry.c b/drivers/crypto/aspeed/aspeed-acry.c
index 7ef7013..9ab0892 100644
--- a/drivers/crypto/aspeed/aspeed-acry.c
+++ b/drivers/crypto/aspeed/aspeed-acry.c
@@ -729,11 +729,6 @@ static int aspeed_acry_probe(struct platform_device *pdev)
 	if (acry_dev->irq < 0)
 		return acry_dev->irq;
 
-	rc = devm_request_irq(dev, acry_dev->irq, aspeed_acry_irq, 0,
-			      dev_name(dev), acry_dev);
-	if (rc)
-		return rc;
-
 	acry_dev->clk = devm_clk_get_enabled(dev, NULL);
 	if (IS_ERR(acry_dev->clk)) {
 		dev_err(dev, "Failed to get acry clk\n");
@@ -772,15 +767,22 @@ static int aspeed_acry_probe(struct platform_device *pdev)
 						 GFP_KERNEL);
 	if (!acry_dev->buf_addr) {
 		rc = -ENOMEM;
-		goto err_engine_rsa_start;
+		goto err_tasklet_kill;
 	}
 
+	rc = devm_request_irq(dev, acry_dev->irq, aspeed_acry_irq, 0,
+			      dev_name(dev), acry_dev);
+	if (rc)
+		goto err_tasklet_kill;
+
 	aspeed_acry_register(acry_dev);
 
 	dev_info(dev, "Aspeed ACRY Accelerator successfully registered\n");
 
 	return 0;
 
+err_tasklet_kill:
+	tasklet_kill(&acry_dev->done_task);
 err_engine_rsa_start:
 	crypto_engine_exit(acry_dev->crypt_engine_rsa);
 clk_exit:
@@ -793,8 +795,9 @@ static void aspeed_acry_remove(struct platform_device *pdev)
 	struct aspeed_acry_dev *acry_dev = platform_get_drvdata(pdev);
 
 	aspeed_acry_unregister(acry_dev);
-	crypto_engine_exit(acry_dev->crypt_engine_rsa);
+	devm_free_irq(&pdev->dev, acry_dev->irq, acry_dev);
 	tasklet_kill(&acry_dev->done_task);
+	crypto_engine_exit(acry_dev->crypt_engine_rsa);
 }
 
 MODULE_DEVICE_TABLE(of, aspeed_acry_of_matches);
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

