Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047096;
	b=zlAbfkB7ApoZQ0RXFcjVbP5Ug/ik/d2BRKOBQ8Zss/4kcTYny5y860OZOi+DZwTMnN58
	 Jo9IL7Y0lLt8WFQ3rT+3P2/MbjtjFeFhhXO3rrS5gyEiJB2Dvm9SFt+vj8BF9DHA7F+xf
	 vyZDY7NUPFteNekTVWz/wfO3iQMqIqfUTLnG/1H+Z52ELGqfHteyRufKfxC11wgdHRH5e
	 CaVTDCDLNERwK+j6drvQW4DtmSiCdrZ6iomdqM/TI1ual0FA2Dk5AKrSttTZBECQ3Da5J
	 Q93RlhIJ4Ls1SATkqAYnJQrhM/88U1friW8kYaPtTURHsLHcbZ4CUJ/sFFppLGtbB9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047096;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=VS3u8AFuZPdM1BEaUmwPez8vjaiOttD6dr5m3+EQCcA=;
	b=thk+se3sq5OgXO9LcmAF51sQUuFFlw9WCOfBrXNpZxTE+TIkNJRfVbV6z+F35qt/0PbV
	 ujLjG7Y/FIEGgCu2zr/eePx7Ec3KALrH20sOZg+NeqOvVuCjfsePKxApTHJ3vdgnNE1k6
	 cS1+UNi2wzi2LLZXAkvJIq0aL1T9rgoWxvx3QoOBHOdMw7gumUBgePyNzEcZKRGlEvgfJ
	 40kRc6zAFy0lrdbwmMiH8Pebqs2K7BI3iqiThG4bHEsup4W1K2V0AZhUOLI/eCjMRFuQZ
	 Py36hVehuInRDD0X6GX0M9heVwdbSs5HWaalzL7UJxO1gee5byps/wTYpKcdPBt/rxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=NRpL4dwX;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5FB0606A31D;
	Sat, 12 Dec 2026 03:44:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5FB0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=NRpL4dwX
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a96ab4b;
	Sat, 12 Dec 2026 11:44:51 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] crypto: sahara - init dma_completion before the IRQ request
Date: Sat, 12 Dec 2026 11:44:49 +0800
Message-ID: <20261212034450.2879930-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa2685a81ca03a1kunm2799cc6910062b
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCQ09KVh4eGB1PTUIeSk1MSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=NRpL4dwXcr3AG72KRv0GMw8qz+07xwP9tNinB6aF/dMRvFeL/5M1yb6kJPmdSqJggVCu0uP/xWwS+LRa5CK4tFo1K9mqbTkddHoM7loLOZ1gmS1H+jQKB0QdTc+PFkkzJ228tkXPV9uaqIxXuHiH7+cAFH01OXbrFiee9P5GCiE=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=VS3u8AFuZPdM1BEaUmwPez8vjaiOttD6dr5m3+EQCcA=;
	h=date:mime-version:subject:message-id:from;

sahara_probe() requests its interrupt before it initializes the
completion that the interrupt handler signals:

  err = devm_request_irq(&pdev->dev, irq, sahara_irq_handler,
                         0, dev_name(&pdev->dev), dev);
  ...
  init_completion(&dev->dma_completion);

at drivers/crypto/sahara.c:1305 and :1371.

devm_request_irq() passes no IRQF_NO_AUTOEN, so __setup_irq() starts the
line up and unmasks it before it returns.  A device that raises an
interrupt, or one left pending by the bootloader, is therefore delivered
while dev->dma_completion is still the all-zero object that
devm_kzalloc_obj() returned at :1288.

sahara_irq_handler() (:1209) returns early only when the status register
says the engine is busy (:1220); any other state, including the idle
state of a device that has not been started yet, falls through to
complete(&dev->dma_completion) at :1226.  complete() takes x->wait.lock,
which is zero and not a real lock object, and then calls
swake_up_locked(): list_empty() compares task_list.next == NULL against
&task_list, so the list is taken as non-empty and list_first_entry()
turns NULL into 0xfffffffffffffff8.  Reading curr->task from there is an
out-of-bounds read; in interrupt context the resulting oops panics the
machine.

An interrupt delivered after the line is unmasked reaches complete()
on the zeroed object:

 BUG: KASAN: out-of-bounds in complete+0x5f/0xe0
 Read of size 8 at addr fffffffffffffff8 by task repro/84
 Call Trace:
  <IRQ>
  complete+0x5f/0xe0
  sahara_irq_handler+0x56/0x210 [sahara]
  __handle_irq_event_percpu+0x115/0x430
  handle_irq_event+0x59/0xc0
  handle_simple_irq+0xdf/0x100
  irq_sim_handle_irq+0x165/0x170
  irq_work_single+0xfb/0x110
  irq_work_run_list+0x46/0x60
  </IRQ>
 Kernel panic - not syncing: Fatal exception in interrupt

Initialize the completion before the IRQ is requested, so that any
interrupt delivered from the moment the line is unmasked operates on an
initialized object.  The initialization only touches dev->dma_completion,
which is allocated earlier at :1288, and depends on nothing that is set
up between the old and the new position; no failure path in between needs
any additional cleanup.

Fixes: c0c3c89ae347 ("crypto: sahara - replace tasklets with kthread")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/crypto/sahara.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

Tested against a v7.3 kernel built with KASAN, lockdep and DEBUG_SPINLOCK,
with drivers/crypto/sahara.c compiled unmodified as an out-of-tree module
(a small stub supplied the crypto_engine API, which that kernel does not
build) and a kretprobe holding probe() for 3 s right after
devm_request_threaded_irq() returns while a kernel thread on the other CPU
raises the interrupt: the report above appeared in 4/4 runs.  With this patch
applied to the same tree and the same trigger, 145-146 interrupts landed in
the window and no report appeared (2/2 runs).  checkpatch --strict is clean.
On master b3b75d4f18c4 the patch applies and the order in sahara_probe() is
unchanged; it was not built or run there.

A reproducer is available privately on request.


diff --git a/drivers/crypto/sahara.c b/drivers/crypto/sahara.c
index 81a3a3f2af20..66711dbe9918 100644
--- a/drivers/crypto/sahara.c
+++ b/drivers/crypto/sahara.c
@@ -1297,6 +1297,8 @@ static int sahara_probe(struct platform_device *pdev)
 	if (IS_ERR(dev->regs_base))
 		return PTR_ERR(dev->regs_base);
 
+	init_completion(&dev->dma_completion);
+
 	/* Get the IRQ */
 	irq = platform_get_irq(pdev,  0);
 	if (irq < 0)
@@ -1368,8 +1370,6 @@ static int sahara_probe(struct platform_device *pdev)
 				     "Could not start crypto engine\n");
 	}
 
-	init_completion(&dev->dma_completion);
-
 	version = sahara_read(dev, SAHARA_REG_VERSION);
 	if (of_device_is_compatible(pdev->dev.of_node, "fsl,imx27-sahara")) {
 		if (version != SAHARA_VERSION_3)
-- 
2.43.0

