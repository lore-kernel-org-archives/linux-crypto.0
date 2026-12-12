Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067831;
	b=Xk7N7YkC5+b3vRQtv9osj2wBfGhoz3vgJb32H23XBHlU92l4e5BnWPMcT7I4tjOmOEHc
	 ARW/1Da36+3ysooDt0IT98wDJcPrTz+iCG/KbQ5olqc6GjyNi4nDMPyH/AVO0x9DcCb1s
	 oSvgn1qPHSmB1HWXlx8/5XRZQzEub6Fno5ypuj8qqCBC2auytjyJrMr4pvVKzNknKC1R1
	 DoTXthNKIWeEt+AAcwwOPGzEagGxfinVpCh738Hd2x9gguAH9ap38JvK40o/Y92Afca7N
	 0rjfAqivi1UJxRGooIQdJPUz0azlGd0KTFPWPIx9FfwICkkbH+zWM4T7gX/LrpPjufQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067831;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=12g5r6MVcvklgJIT9b2EO33Igt2srjazGx2yFT1MqGo=;
	b=e57w7XV6Ysrvtas3Vpy6+elMB8dt8mevvpSyMnc4zYaGSoTU63Ge1C4AItXUZCkaJKoO
	 g2wA2/iAl42B9PY1M/Yg/9okqgU0sP0xDfFpwce8zJM4nvWLqKcXA6Nmh+M37fjwzYeAU
	 VWxRPZo2Y9MZKY43KBKsCAMYcc0ZZ2uwQNcvKRZ+9di5Mv75Hp1mVXGClUOS7x2kFnPUo
	 9UH1NQUNC7Uio6FSSXHs9ctVlL3dqYvIQqm1yoo26GrsEEX5GIb802Lb5RsdCxJG4ptRf
	 7haVw9pcOcwqoC42lvsnBNEvVAwtuUSUuIPsQ6PS9TeWbpM9dbCYfgMmLzwb5Vun1Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=WPV3WZkI;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E4A7606A31A;
	Sat, 12 Dec 2026 09:30:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E4A7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=WPV3WZkI
Received: from PKU.. (unknown [223.104.3.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad97209;
	Sat, 12 Dec 2026 17:30:26 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Srujana Challa <schalla@marvell.com>,
	Bharat Bhushan <bbhushan2@marvell.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] crypto: octeontx2: disable AF-PF mbox IRQ before destroy
Date: Sat, 12 Dec 2026 17:30:24 +0800
Message-Id: <20261212093024.2753956-1-haojiang@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26996e48a03a1kunm8163d4da11127c
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTkpMVhgZTkofGhpKS09CHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSktPVUhVSUlOWVdZFhoPEhUdFFlBWU9LSFVKS0hKT0
	hMVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=WPV3WZkIoqNtesq4D1HWKBAQDgHewYrHNZonGQBE44Anr60Bo4QKo2spNC/cpCtS5i09wv8yfORYVBO6EhVnV8++NVquawo3b9wdpM591FN185r7WyD1svyZ8QXpnGbfRWS1McYn39pIHBCJbLaNuueAawL1sFmUwGVt5ikUNqM=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=12g5r6MVcvklgJIT9b2EO33Igt2srjazGx2yFT1MqGo=;
	h=date:mime-version:subject:message-id:from;

otx2_cptpf_remove() destroys the AF-PF mailbox workqueue and mailbox
while the AF-PF mailbox interrupt handler is still registered.
otx2_cptpf_probe() requests otx2_cptpf_afpf_mbox_intr() with
devm_request_irq(), so the handler stays registered until
devres_release_all() runs after otx2_cptpf_remove() returns.  The remove
path only disables the interrupt source in the RVU PF registers with
cptpf_disable_afpf_mbox_intr(), then calls cptpf_afpf_mbox_destroy(),
which destroys afpf_mbox_wq and frees the mailbox allocated by
otx2_mbox_setup(); the IRQ itself is neither disabled nor synchronized
before the mailbox is freed.  An MSI-X interrupt already pending at that
point, or raised by the AF after the PF clears the status bit, is still
delivered to the registered handler, which then reads mbox->dev[0] from
the freed allocation and queues work on the destroyed workqueue.  The
window is short and only opens when an interrupt arrives across the
teardown, which is why this has gone unnoticed.

A KASAN report from Linux 7.4-rc6 (292ac9b693fa) is included below, and
the same report reproduces on current mainline (07aa4b02beee) with the
unmodified rvu_cptpf module.

Stop the interrupt after cptpf_disable_afpf_mbox_intr() and before
cptpf_afpf_mbox_destroy(): read the AF-PF mailbox vector with
pci_irq_vector(pdev, RVU_PF_INT_VEC_AFPF_MBOX), then disable_irq() on
it.  The handler stays registered with devm_request_irq(), so
devres_release_all() still releases it after remove() returns;
disable_irq() keeps otx2_cptpf_afpf_mbox_intr() from being invoked while
the mailbox is torn down and waits for a handler that is already
running.  Once it returns the handler can no longer reach afpf_mbox or
afpf_mbox_wq, and no explicit free_irq() is needed.  The vector is the
one probe() registered with, and a successful probe guarantees that it
was requested.


Fixes: 83ffcf78627f ("crypto: octeontx2 - add mailbox communication with AF")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) with CONFIG_KASAN=y,
CONFIG_DEBUG_SHIRQ=y and CONFIG_DEBUG_OBJECTS=y, using a stub PCI device
that models the RVU PF register window and the AF-PF mailbox window; only
the test environment was modified and the rvu_cptpf module under test was
unmodified. In the test environment only, the destroy window was widened
with a kretprobe. Without the patch the report reproduces in 3/3 runs; with
disable_irq() in place no report appears in 1/1 run, although the fake
interrupt is still delivered 333 times inside the same removal window (the
handler is not entered because the IRQ is disabled). A reproducer is
available privately on request.

Frames marked [test_env] in the reports below are from the test helper
module that models the missing hardware; they are not part of the driver
under test.

[   44.787185] BUG: KASAN: slab-use-after-free in otx2_cptpf_afpf_mbox_intr+0x40/0x120 [rvu_cptpf]
[   44.787216] Read of size 8 at addr ffff88800874bb80 by task reproducer/141
[   44.787240] CPU: 1 UID: 0 PID: 141 Comm: reproducer Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
[   44.787275] Call Trace:
[   44.787282]  <IRQ>
[   44.787433]  otx2_cptpf_afpf_mbox_intr+0x40/0x120 [rvu_cptpf]
[   44.787482]  __handle_irq_event_percpu+0x110/0x430
[   44.787502]  handle_irq_event+0x54/0xc0
[   44.787517]  handle_edge_irq+0x19c/0x360
[   44.787549]  inject_iw_fn+0x62/0xd0 [test_env]
[   44.787570]  irq_work_single+0x94/0x110
...
[   44.788065] Allocated by task 73:
[   44.788117]  otx2_mbox_setup+0x149/0x260 [rvu_mbox]
[   44.788159]  otx2_mbox_init+0x2c/0x200 [rvu_mbox]
[   44.788198]  otx2_cptpf_probe+0x307/0x920 [rvu_cptpf]
...
[   44.788366] Freed by task 73:
[   44.788427]  otx2_mbox_destroy+0x40/0x60 [rvu_mbox]
[   44.788466]  otx2_cptpf_remove+0xd1/0x130 [rvu_cptpf]
[   44.788488]  pci_device_remove+0x69/0xe0
...
[   44.788639] The buggy address belongs to the object at ffff88800874bb80
[   44.788639]  which belongs to the cache kmalloc-96 of size 96

 drivers/crypto/marvell/octeontx2/otx2_cptpf_main.c |    4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/crypto/marvell/octeontx2/otx2_cptpf_main.c b/drivers/crypto/marvell/octeontx2/otx2_cptpf_main.c
index 14c998a9d..892d89670 100644
--- a/drivers/crypto/marvell/octeontx2/otx2_cptpf_main.c
+++ b/drivers/crypto/marvell/octeontx2/otx2_cptpf_main.c
@@ -831,6 +831,7 @@ static int otx2_cptpf_probe(struct pci_dev *pdev,
 static void otx2_cptpf_remove(struct pci_dev *pdev)
 {
 	struct otx2_cptpf_dev *cptpf = pci_get_drvdata(pdev);
+	int irq;
 
 	if (!cptpf)
 		return;
@@ -851,6 +852,9 @@ static void otx2_cptpf_remove(struct pci_dev *pdev)
 	otx2_cpt_cleanup_eng_grps(pdev, &cptpf->eng_grps);
 	/* Disable AF-PF mailbox interrupt */
 	cptpf_disable_afpf_mbox_intr(cptpf);
+	irq = pci_irq_vector(pdev, RVU_PF_INT_VEC_AFPF_MBOX);
+	if (irq > 0)
+		disable_irq(irq);
 	/* Destroy AF-PF mbox */
 	cptpf_afpf_mbox_destroy(cptpf);
 	/* Free LMTST memory */
-- 
2.43.0
