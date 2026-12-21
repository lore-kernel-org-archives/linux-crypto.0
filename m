Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829954;
	b=R/aoBit7yXMwOw1H8XVjiA1I0MU1flKJ2o6/E2e9Y9zQGwpNA3mmxSO3ouvPs1tiLF6X
	 kTMu01Irk8PqsjRvxyrqr3XazvRUYE3yqX2XejNRs0WlMpc7sEbJ91YsUCFKdkbjgT2z0
	 BFAJCgMAhofhT1Wtww5lAJcaD12qiZRkmc9G+a+ucQYzgxvqCpMmGMFMLjP0R39/y43T9
	 3pCxKuikr8D7m/sx/qgFXM1jS4acbLlU+mpsD3lXb2spYDxaMij31tFV9H00sIZxf5lLQ
	 0qGtwMEXH7k+xITpmVHl+xpmRgqNEzRJz2XKY0NwjkoA5wZWLuQGP2t8EJkmoDIW3Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829954;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=9ib00/tlDHG2xSTI64ZV0HnwTzc/CAvhgqh9m0RWaMA=;
	b=uT4wAqFK3AIq750hgl9sHXIYsfSWqjtP+phnQcek7XgJ0AWljmxB7s/qtFtKrAjdx1bg
	 9k+JGTclIBqYGlhTBZTOfuGDxDFyQ0w4TbyRbRNgzD2EhZhnaBjYLVjMiC1B7LSKFd4Q1
	 gqX4gbCxhhcRgaJX3O1uNBdRPHHlnuEFH59cqVfUwB8N5aUwn78pEapy1k4GWoBx5ukst
	 I2hdjnyuAl8zIoziz5EKX4HKSek57EBOxdDU5IC3m7tMpe8ZjjcIf9q/dNQP/qroV/Ewd
	 4FW0QmhrZKEtN80omV7JX7DOZVCWKIaoE1BqO234rme3mQm83zUbMpVggZ+ZNqMYbpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66BA7606A333
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 05:12:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66BA7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowAAHLUYmtShr6Z6BAA--.2313S9;
	Mon, 21 Dec 2026 13:12:24 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Herbert Xu <herbert@gondor.apana.org.au>,
 David S. Miller <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org
Subject: [PATCH] crypto: nitrox: replace smp_mb__after_atomic() with smp_mb()
 after atomic_set()
Date: Mon, 21 Dec 2026 05:12:06 -0000
Message-ID: <179782992658.3852368.3355380315791405700@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:zQCowAAHLUYmtShr6Z6BAA--.2313S9
X-Coremail-Antispam: 1UD129KBjvJXoW7KFWDJw1rJFyUKw4DKr17Wrg_yoW8CFWUpF
	W8GF1vyFZFqa1DJ34kXr1rZ34rua9Iy3sag3ySkFWUZ3ZxK398AF12krW3JF1kG3s7AFW7
	ta4UCa4kJ3WUXF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPCb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vE
	x4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52
	x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWU
	AwAv7VC2z280aVAFwI0_Cr0_Gr1UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrw
	CY02Avz4vE14v_GrWl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2Iq
	xVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r
	1Y6r17MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Xr0_Ar1lIxAIcVC0I7IYx2IY
	6xkF7I0E14v26r4UJVWxJr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2js
	IE14v26F4j6r4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI
	43ZEXa7IU5-vKUUUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Replace `smp_mb__after_atomic()` with `smp_mb()` after `atomic_set(&ndev->state, ...)` at both locations in `nitrox_probe()` (`drivers/crypto/cavium/nitrox/nitrox_main.c`).

Affected Location:
- Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
- File: `drivers/crypto/cavium/nitrox/nitrox_main.c:492`

```c
	atomic64_set(&ndev->stats.posted, 0);
	atomic64_set(&ndev->stats.completed, 0);
	atomic64_set(&ndev->stats.dropped, 0);

	atomic_set(&ndev->state, __NDEV_READY);
	/* barrier to sync with other cpus */
	smp_mb__after_atomic();

	err = nitrox_crypto_register();
	if (err)
		goto crypto_fail;

	return 0;
```

Analysis:
LKMM combinator misbinding in `drivers/crypto/cavium/nitrox/nitrox_main.c:492,504` (`smp_mb__after_atomic()` after `atomic_set`).

Verification:
Verified directly against the target source tree; full project build and hardware test were not executed in this environment.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/drivers/crypto/cavium/nitrox/nitrox_main.c b/drivers/crypto/cavium/nitrox/nitrox_main.c
--- a/drivers/crypto/cavium/nitrox/nitrox_main.c
+++ b/drivers/crypto/cavium/nitrox/nitrox_main.c
@@ -489,7 +489,7 @@
 
 	atomic_set(&ndev->state, __NDEV_READY);
 	/* barrier to sync with other cpus */
-	smp_mb__after_atomic();
+	smp_mb();
 
 	err = nitrox_crypto_register();
 	if (err)
@@ -501,7 +501,7 @@
 	nitrox_debugfs_exit(ndev);
 	atomic_set(&ndev->state, __NDEV_NOT_READY);
 	/* barrier to sync with other cpus */
-	smp_mb__after_atomic();
+	smp_mb();
 pf_hw_fail:
 	nitrox_pf_sw_cleanup(ndev);
 pf_sw_fail:
@@ -539,7 +539,7 @@
 
 	atomic_set(&ndev->state, __NDEV_NOT_READY);
 	/* barrier to sync with other cpus */
-	smp_mb__after_atomic();
+	smp_mb();
 
 	nitrox_remove_from_devlist(ndev);

