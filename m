Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067824;
	b=mbP4v2ZDefv3HfBJ/kcAprqPbBlIx9Oy0l5lWn9AXWdt0WtRNb38VdN9ZiKS1VxDeLsg
	 ZtNnlaqM0KLjxe4vutVDe84ZK3Z80hWjBx4/DDhhRw7rJ81gVEHS6GOAuHDidqBGA6cE2
	 HuqLs9g+5yX6Khs2UF1u+NICNiNyRGCBVxdCqILN2jwA7UEQ9riFJPSRTjhNFWIJeYM+8
	 6uV0wq2ibZEWTa5WOqvUTZ0riajF6zkr5seA0yR0X6X+Eb0Hfz1/ZYql4fDz2qPFMHu+d
	 jERSyku2athh5q21Td2bLKIE/J9xlIn8fWMDL7VPwLtprwGSylxUxkGvyp1Fe/W+KDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067824;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=SLhMuqAuaiRsoGDTDzNEDLPuW4VRbhi/IDCnJ0SY7YU=;
	b=OifnvPOHuv/BE8DynA0C0Pers9OEl479g4DlPJJZkcqsjHndEAarin9FKJ4der0tTKZn
	 q9OaeGiddQXzRiKanQh5zrY5aCiWBPlZcSTGdmXHuhGyJvI71nvmLeCa6ITlzThidct2c
	 5llE0e+aX8FWgfha29PFnfugO5aZEgNjV00a4t9hjovt11GPWiBqEu/ykKWT41M2MQ9RH
	 JSYCfb3MZFPvaOuAhfl2hAwKQYIoYpJtgqwIl1nureGw2S8HZHYUvMl0IiQeQc+Y8UHZ2
	 G4Wv7Ja6RGZWiJb8YrrZp8f9D570/q7nKS3EGTq8ycmXMETFWFE04TA7BCT+zBz4Exg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=dpO4gZgi;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB059606A325;
	Sat, 12 Dec 2026 09:30:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB059606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=dpO4gZgi
Received: from PKU.. (unknown [223.104.3.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad96995;
	Sat, 12 Dec 2026 17:30:20 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: George Cherian <gcherian@marvell.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] crypto: cavium/cpt: unregister algorithms before freeing queues
Date: Sat, 12 Dec 2026 17:30:19 +0800
Message-Id: <20261212093019.2753885-1-haojiang@stu.pku.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa26996cd3503a1kunm544abca9111266
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGUhMVhhKS09LQ0xKGB1MTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSktPVUhVSUlOWVdZFhoPEhUdFFlBWU9LSFVKS0hKT0
	hMVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=dpO4gZgijB0f2yIUc5F/PDR43GlI16WoVacXgsYcmpRk55WlEW9YHrDS0pEEWHA+yW/2FrvV9NqqXo+XasdwYBt91BDz0YvnbDFzQ1ccZE2TvyhVRHpzWwx10h++8heK/4vqHFQ7OvkShYSs7sYGYoOCtRlDnfacBdYaaTJ4Ycg=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=SLhMuqAuaiRsoGDTDzNEDLPuW4VRbhi/IDCnJ0SY7YU=;
	h=date:mime-version:subject:message-id:from;

cptvf_remove() frees the pending and command queues of the VF with
cptvf_sw_cleanup() before cvm_crypto_exit() unregisters the cavium
skciphers.  The algorithms are registered globally when the fourth VF is
probed, so they stay reachable through crypto_alloc_skcipher() until the
end of cptvf_remove().  A request that resolves to cvm_encrypt() after
cptvf_sw_cleanup() has run enters cptvf_do_request() ->
process_request() -> get_free_pending_entry(), which reads
pending_entry->busy from the freed pending queue.  The window is only a
few instructions wide, which is why this is not seen in normal operation.

A KASAN report obtained on Linux 7.4-rc6 (292ac9b693fa) is included below.

Unregister the algorithms before the queues are freed.  cvm_crypto_exit()
does not depend on the queues, cannot fail, and only updates the global
crypto registry and dev_handle, so moving the call across
cptvf_sw_cleanup() changes the ordering without adding a failure path or
new locking.  Once it has run, a new crypto_alloc_skcipher() lookup can no
longer select the cavium implementation, so cvm_encrypt() cannot reach the
freed queues.

Fixes: c694b233295b ("crypto: cavium - Add the Virtual Function driver for CPT")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) and on current mainline
(07aa4b02beee), with CONFIG_KASAN=y and a software PCI environment built
from stub modules (the VF driver needs four VFs, MSI-X and a PF mailbox).
Without the patch the KASAN use-after-free reproduces in 3/3 runs on
7.4-rc6 and in 1/1 run on mainline; with the patch applied it does not
appear in 2/2 runs with the same test setup, and the lookup inside the
window falls back to the generic cbc-aes-lib implementation.  The module
under test was the unmodified tree build in the unpatched runs.
A reproducer is available privately on request.

Note that the reorder only takes effect when the removal drives
dev_handle.dev_count to zero, i.e. it is the last bound VF; removing a VF
while other VFs stay bound is a separate teardown path that this patch
does not change.

[   10.321722] BUG: KASAN: use-after-free in process_request+0x7d4/0xe70 [cptvf]
[   10.321748] Read of size 1 at addr ffff88800c3a0000 by task repro/83
[   10.321773] CPU: 0 UID: 0 PID: 83 Comm: repro Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
[   10.321806] Call Trace:
[   10.321954]  process_request+0x7d4/0xe70 [cptvf]
[   10.322093]  cvm_encrypt+0x255/0x280 [cptvf]

 drivers/crypto/cavium/cpt/cptvf_main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
diff --git a/drivers/crypto/cavium/cpt/cptvf_main.c b/drivers/crypto/cavium/cpt/cptvf_main.c
--- a/drivers/crypto/cavium/cpt/cptvf_main.c
+++ b/drivers/crypto/cavium/cpt/cptvf_main.c
@@ -820,11 +820,11 @@
 		free_irq(pci_irq_vector(pdev, CPT_VF_INT_VEC_E_DONE), cptvf);
 		free_irq(pci_irq_vector(pdev, CPT_VF_INT_VEC_E_MISC), cptvf);
 		pci_free_irq_vectors(cptvf->pdev);
+		cvm_crypto_exit();
 		cptvf_sw_cleanup(cptvf);
 		pci_set_drvdata(pdev, NULL);
 		pci_release_regions(pdev);
 		pci_disable_device(pdev);
-		cvm_crypto_exit();
 	}
 }
 
-- 
2.43.0
