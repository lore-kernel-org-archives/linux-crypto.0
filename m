Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908264;
	b=xKSH2LbdOCjFUkbW0pT4Xlp/eMXYNwefwEPgNiprh9a+v/P45sE/sAtObDYctgpTabNo
	 E07HItvdd+vWYSVLdJKdgkelMWMB9b3MIFfm6mrSYzczLzad0zDAdutQ3JNimtI+GCwVi
	 RtB070Edu74SkldgDQzbT/R1AoOONzGFylYPR3cmr/yZI5rqSKQ4+ABog+6ELrTdv/rLH
	 d2sK4dw6EXAoj/wsTVDlbpqaOYmrXZVipemVnPJfZ0WZGMJp0E9SyFJ/h0Spj7IjUAJBt
	 kjPDW48ZL/ln1u4bNV4YSW1JLFcD5l9qj/Vp1+pFRDDPoyf7Wf9D05nVLDOQ/27dcHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908264;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=pBNc9G3VL3N94xtOt3Qn4Qy/yB4djWDi8x5icXcjh/I=;
	b=bK5T5R9o5+DB2Ns8OCgLydXw2wLp5O1ts63woBGoNLy9/NI7miI030HyNcyN4CpoTo/J
	 sIYJRtZ8EF7/T6SyBo5Bjppao60jxLQUXiN7TCn+9JBBkefb1M67xEyl24AE5/Gk96WR2
	 7kIK0YEwA6Ta9aNtFIBzmdcr2pHeqOZIufv1nMCoUS6KCZeXALPpQTEYtIYo5jlk06f79
	 9rUDWlGiMR3eANHSN3BG0EsDUpqCU2yZYcU07WCsWSwLpESCHi+5hZWqk2GDUv1ZPTc+D
	 9i87EbahDXrcnCSaBz4+OdtlQDZtXhDKKoVnRO9pJ9ExiEnc30/S+UFiCUqqD2/YxBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79DF4606A696;
	Tue, 22 Dec 2026 02:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79DF4606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowADXN0EZ5ylr3nmSAA--.12527S8;
	Tue, 22 Dec 2026 10:57:35 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: Herbert Xu <herbert@gondor.apana.org.au>, David S. Miller <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] crypto: nitrox: order ndev->state transitions properly
Date: Tue, 22 Dec 2026 02:54:20 +0000
Message-ID: <179790806012.1290947.11232080328826719254@otcaix.iscas.ac.cn>
In-Reply-To: <179782992658.3852368.3355380315791405700@otcaix.iscas.ac.cn>
References: <179782992658.3852368.3355380315791405700@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:zQCowADXN0EZ5ylr3nmSAA--.12527S8
X-Coremail-Antispam: 1UD129KBjvJXoWxZr47Jry8XFy3Kr4rtFy3XFb_yoWrJr4fpF
	WUGFWqkrZFqF4UGr4kXw48Z34rG34SyryY93yfG34jv3W3G398AF1akrWYyF1DJ3s7JFWx
	tayUC3WDJF1UXF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPFb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUCVW8JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4j6F4UM28EF7xvwVC2z280
	aVCY1x0267AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcV
	AaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0E
	x4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY02Avz4
	vE14v_Gr1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG
	67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMI
	IYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E
	14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJV
	W8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUg7GO
	DUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

nitrox_probe() and nitrox_remove() pair atomic_set() with
smp_mb__after_atomic(). Because atomic_set() is not an atomic RMW
operation, smp_mb__after_atomic() provides no hardware ordering on
weakly ordered architectures (see Documentation/atomic_t.txt).

Pair atomic_set_release() on ready publication (including
nitrox_pf_reinit()) with atomic_read_acquire() in nitrox_ready(), and
use smp_mb() where ordering against subsequent registration or teardown
is required.

Found by static analysis and manual code review. Not triggered at
runtime and not tested on Nitrox hardware.

Fixes: 14fa93cdcd9b ("crypto: cavium - Add support for CNN55XX adapters.")
Fixes: 41a9aca6a2f3 ("crypto: cavium/nitrox - Added support for SR-IOV configuration.")
Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Changes in v2:
- Pair release/acquire across probe, reinit, and nitrox_ready().
- Add Fixes tags and thread under v1.

diff --git a/drivers/crypto/cavium/nitrox/nitrox_dev.h b/drivers/crypto/cavium/nitrox/nitrox_dev.h
index c2d0c23fb..6463aa1b7 100644
--- a/drivers/crypto/cavium/nitrox/nitrox_dev.h
+++ b/drivers/crypto/cavium/nitrox/nitrox_dev.h
@@ -291,7 +291,7 @@ static inline void nitrox_write_csr(struct nitrox_device *ndev, u64 offset,
 
 static inline bool nitrox_ready(struct nitrox_device *ndev)
 {
-	return atomic_read(&ndev->state) == __NDEV_READY;
+	return atomic_read_acquire(&ndev->state) == __NDEV_READY;
 }
 
 static inline bool nitrox_vfdev_ready(struct nitrox_vfdev *vfdev)
diff --git a/drivers/crypto/cavium/nitrox/nitrox_main.c b/drivers/crypto/cavium/nitrox/nitrox_main.c
index 54b2db6bb..1be9ae557 100644
--- a/drivers/crypto/cavium/nitrox/nitrox_main.c
+++ b/drivers/crypto/cavium/nitrox/nitrox_main.c
@@ -487,9 +487,9 @@ static int nitrox_probe(struct pci_dev *pdev,
 	atomic64_set(&ndev->stats.completed, 0);
 	atomic64_set(&ndev->stats.dropped, 0);
 
-	atomic_set(&ndev->state, __NDEV_READY);
-	/* barrier to sync with other cpus */
-	smp_mb__after_atomic();
+	atomic_set_release(&ndev->state, __NDEV_READY);
+	/* Publish readiness before registering the algorithms. */
+	smp_mb();
 
 	err = nitrox_crypto_register();
 	if (err)
@@ -500,8 +500,8 @@ static int nitrox_probe(struct pci_dev *pdev,
 crypto_fail:
 	nitrox_debugfs_exit(ndev);
 	atomic_set(&ndev->state, __NDEV_NOT_READY);
-	/* barrier to sync with other cpus */
-	smp_mb__after_atomic();
+	/* Order the state change before tearing down PF resources. */
+	smp_mb();
 pf_hw_fail:
 	nitrox_pf_sw_cleanup(ndev);
 pf_sw_fail:
@@ -538,8 +538,8 @@ static void nitrox_remove(struct pci_dev *pdev)
 		 ndev->hw.vendor_id, ndev->hw.device_id);
 
 	atomic_set(&ndev->state, __NDEV_NOT_READY);
-	/* barrier to sync with other cpus */
-	smp_mb__after_atomic();
+	/* Order the state change before tearing down PF resources. */
+	smp_mb();
 
 	nitrox_remove_from_devlist(ndev);
 
diff --git a/drivers/crypto/cavium/nitrox/nitrox_sriov.c b/drivers/crypto/cavium/nitrox/nitrox_sriov.c
index 43287f847..35300fcb1 100644
--- a/drivers/crypto/cavium/nitrox/nitrox_sriov.c
+++ b/drivers/crypto/cavium/nitrox/nitrox_sriov.c
@@ -117,7 +117,7 @@ static int nitrox_pf_reinit(struct nitrox_device *ndev)
 	nitrox_config_pkt_solicit_ports(ndev);
 
 	/* set device to ready state */
-	atomic_set(&ndev->state, __NDEV_READY);
+	atomic_set_release(&ndev->state, __NDEV_READY);
 
 	/* register crypto algorithms */
 	return nitrox_crypto_register();

