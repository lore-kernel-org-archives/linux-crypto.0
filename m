Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795938003;
	b=L3rTF0DNB523HG6YjneOyb+FEf+RQvimJ8Uk+Je++C9MdBLdfGJwyaS6R+6tjL5NLDJk
	 Akj5jOMNgBjkkZrgr6w8C0rTZgT+6tm6fBELhdPBHRALn6gKA9j3XE2qT6CMa+UXdOG8K
	 AO1KYOm+NID1/zxhC+Lo+DjQRanjrkOyo6ZxwE52XSIWfntWGZZoTa8LjexZU1exbks4y
	 1VDqzM8GUoAeQ49ZwK6Aj7uiBkAnCmwss35sCGKYDGmTX5MeKf7VeZ9DBgngnb3S3+3KP
	 AFVwHge0h+Y5eRb5Ytg8uJu9k6+2/i5pz1ggrQ0zScasADWrPSiciPkVHP7+pmTCKZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795938003;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=hIQ3Aiet/nNaWCd/bK1kovFBLlzC3fbW3Nv4WPPG2FA=;
	b=UGLvLh5rQ1ValBLGWMxMD9PNaqvKGHuGtW9hI3vB9dWm9Je9ChThLKL5Xksi6BBHbup2
	 1+/6sg2Ye0Ijs0yBp5+43FO1gOTQjZRws/jpnZh/97l2AECs62IX9Hke+yGTjCsIQpKeP
	 xDVYfwT96Ivm8qm+3uuDxrT4h4mDT7nbjRDzvyHuiJL7YO+K682EwOBlFjIMuqXcOURSS
	 8TmUrNIWhdUMBN+KSFB8AAlNP9hzf+0aCU2oLhfy1wXA7ZgPvo5bXH1XbnGB20mNNmDLo
	 jYy45LhaTXCI6TobgWW4VRn/t9D0rKZIpgsbaGDqpUdr0N+YWtEgID+vBXhkXRTG5AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=P805XXkv;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68A5F606A31C
	for <linux-crypto@vger.kernel.org>; Sun, 29 Nov 2026 07:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68A5F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=P805XXkv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=hI
	Q3Aiet/nNaWCd/bK1kovFBLlzC3fbW3Nv4WPPG2FA=; b=P805XXkvoMvUdbda+0
	sImkpdFFpP93jT1W7QXm5s+1mXh75J3bJczJV/qP0Ragl9zlYn+jGMU1AIEWhdtZ
	EEOn1IMCjFoppdhk4dw/Oej9pun/ZS9etxNlknVMJNDjQQCad7aqjCGeyptUJUJI
	ifCmtZmNRzps4XxKD+VyPYE5A=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wAXBzmZ1gtr4kPkLA--.36381S2;
	Sun, 29 Nov 2026 15:39:07 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: horia.geanta@nxp.com,
	pankaj.gupta@nxp.com,
	sahil.malhotra@nxp.com,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	kuba@kernel.org,
	leitao@debian.org
Cc: linux-crypto@vger.kernel.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH] crypto: caam: Fix double free in caam_qi_init()
Date: Sun, 29 Nov 2026 15:39:03 +0800
Message-Id: <20261129073903.1614904-1-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wAXBzmZ1gtr4kPkLA--.36381S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrKF4kKFWUKFWrCr43KFW3ZFb_yoWkCrc_CF
	WS9F4xWF48Ww1DKr1UGr4YvrWava93KaykWr4ktF9xtr9Ikw4j9FnF9F43Ar109w4xCFn0
	9FZFyr1fAr1xujkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRNOzsDUUUUU==
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7ht552sL1pvfoAAA35

If devm_add_action_or_reset() fails, the error handling
function caam_qi_shutdown() would be called to release
the resources. Jump directly to the temporary cpumask
cleanup instead of releasing these resources a second time.

Fixes: 82c81e740def ("crypto: caam: Unembed net_dev structure from qi")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 drivers/crypto/caam/qi.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/crypto/caam/qi.c b/drivers/crypto/caam/qi.c
index c4bfe8e4aa2c..4cad821a3947 100644
--- a/drivers/crypto/caam/qi.c
+++ b/drivers/crypto/caam/qi.c
@@ -791,14 +791,10 @@ int caam_qi_init(struct platform_device *caam_pdev)
 	caam_debugfs_qi_init(ctrlpriv);
 
 	err = devm_add_action_or_reset(qidev, caam_qi_shutdown, qidev);
-	if (err)
-		goto fail2;
-
-	dev_info(qidev, "Linux CAAM Queue I/F driver initialised\n");
+	if (!err)
+		dev_info(qidev, "Linux CAAM Queue I/F driver initialised\n");
 	goto free_cpumask;
 
-fail2:
-	kmem_cache_destroy(qi_cache);
 fail:
 	free_caam_qi_pcpu_netdev(clean_mask);
 fail_fqs:
-- 
2.25.1

