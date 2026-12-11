Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981614;
	b=GBmUWaeJ+c0z3mKtfufQrNfYWd1mpIvv0fnm1JHDEK4DxspCzEMaCtq7N8gZoJVo7sXS
	 K6xuZ30HaPUjUi7TGiIsNaHYFB2OlVzblGqfbaNWV/1M3E78EKSC+jLfit43spB1Ifm5r
	 uqlYdOYAMBtXzuemJtKuG/dfIoVRexhl7cMyoaCYf7HtDPVmWNrrsxnP/IIOYUMYxj+IK
	 8XpSVFszHd9mdgoc2qY6eMUG5QV8czDXuk+3RUErIytJmx0p/a6aKRJC9+pTJRJRF+mle
	 m/i31ogSriifFOdHLaBdAMnWLZgRjNC13cmEfWpm595fx+lbLlDjO3pGhhuxKH2ISsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981614;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=gs0jAU+vnvPupG33OJiKLsbCw8pM3i5a9SLw5/UTBKQ=;
	b=WHc6jOZFrFcX+kn85ujUlryZDmKEYXmkjD2bDe77uzDdcsIVNJE/vChUfp2olLoZMmZ+
	 5MV9EsPJN/lTondBsxugIbnnPKFQrthOxnFozwTYA7hsAm7t8l1GNnD2lSm/th1Tq9oTU
	 sDNULDHhZYnOWvYqWpMRwDDQkK5SRDlhPNgD0d/eF5e/IayIrD5JKrGdojFk5JohdCewn
	 wTb8jCQGPqpZv48DxOfTv9Im4VAYuEO9QuGWEYwahNqGn+xr4HZ0hwtbVNESJXLQ7qTxH
	 jOUKIKiE14wVYGKAJOYNPKUs52o2vXWv7oid6gIZm39js8+i34dkN3jAWuH1UaiERzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=TR8yrKW5;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C4BB606A338;
	Fri, 11 Dec 2026 09:33:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C4BB606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=TR8yrKW5
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7096f1f4f;
	Fri, 11 Dec 2026 17:33:28 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Antoine Tenart <atenart@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] crypto: inside-secure - init ring work and locks before the IRQ
Date: Fri, 11 Dec 2026 17:33:26 +0800
Message-ID: <20261211093327.599174-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26473509103a1kunmfdef6090d13cf
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZQkwdVh9JTkNOS0kaTB9KTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=TR8yrKW5DD2PKfKnNBzSGjCNx/uQSZFkV20s8c9qwPLYJOSkkh0ZeLyFM+Y6bZdsqiwdfShJSXHOqGdgPrFou9lPQR6V68DTlavBSGf61xAAtAGdszHfBwJQ8x7hOi2w9dOxp914wwTJgYqm0Btbl3/PTYIHtFmmp2swnPVC5pc=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=gs0jAU+vnvPupG33OJiKLsbCw8pM3i5a9SLw5/UTBKQ=;
	h=date:mime-version:subject:message-id:from;

safexcel_probe_generic() registers each ring's threaded interrupt with
devm_request_threaded_irq() before it initializes priv->ring[i].workqueue,
INIT_WORK(&priv->ring[i].work_data.work, ...), crypto_init_queue() and the
ring spinlocks.  The device clocks are already enabled and the ring
interrupts are only masked later in safexcel_hw_init(), so an interrupt
that arrives once the handler is registered runs
safexcel_irq_ring_thread() against the zeroed ring:
safexcel_handle_result_descriptor() takes the uninitialized
priv->ring[ring].lock and queue_work() is called with a NULL workqueue.

Move the per-ring initialization ahead of the interrupt registration so
that everything the handler uses is ready before the handler can run.

The crash seen when an interrupt arrives during the window:

 BUG: KASAN: null-ptr-deref in __queue_work+0x96/0x970
 Read of size 4 at addr 00000000000001c0 by task irq/26-crypto-s/82
 Call Trace:
  <TASK>
  __queue_work+0x96/0x970
  queue_work_on+0x7c/0x80
  safexcel_irq_ring_thread+0x37b/0x450 [crypto_safexcel]
  irq_thread_fn+0x45/0xb0
  irq_thread+0x275/0x470
  kthread+0x1dc/0x220
  </TASK>

Fixes: 1b44c5a60c13 ("crypto: inside-secure - add SafeXcel EIP197 crypto engine driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/crypto/inside-secure/safexcel.c | 29 +++++++++++++------------
 1 file changed, 15 insertions(+), 14 deletions(-)

Tested on v7.3 (x86_64, KASAN + LOCKDEP) with an EIP97 platform-device stub:
injecting one ring interrupt right after devm_request_threaded_irq() returns
gives "INFO: trying to register non-static key" in
safexcel_handle_result_descriptor() followed by a KASAN null-ptr-deref in
__queue_work() from safexcel_irq_ring_thread() on the unpatched driver (3/3
runs); with this patch applied the same trigger produces no warning and no
crash (1/1).  Build tested with the same config before and after, both with
default flags and W=1: no new warnings; checkpatch.pl --strict is clean.

diff --git a/drivers/crypto/inside-secure/safexcel.c b/drivers/crypto/inside-secure/safexcel.c
index c8b559bf084f..88f8448da29f 100644
--- a/drivers/crypto/inside-secure/safexcel.c
+++ b/drivers/crypto/inside-secure/safexcel.c
@@ -1643,20 +1643,6 @@ static int safexcel_probe_generic(void *pdev,
 		ring_irq->priv = priv;
 		ring_irq->ring = i;
 
-		irq = safexcel_request_ring_irq(pdev,
-						EIP197_IRQ_NUMBER(i, is_pci_dev),
-						is_pci_dev,
-						i,
-						safexcel_irq_ring,
-						safexcel_irq_ring_thread,
-						ring_irq);
-		if (irq < 0) {
-			dev_err(dev, "Failed to get IRQ ID for ring %d\n", i);
-			ret = irq;
-			goto err_cleanup_rings;
-		}
-
-		priv->ring[i].irq = irq;
 		priv->ring[i].work_data.priv = priv;
 		priv->ring[i].work_data.ring = i;
 		INIT_WORK(&priv->ring[i].work_data.work,
@@ -1678,6 +1664,21 @@ static int safexcel_probe_generic(void *pdev,
 
 		spin_lock_init(&priv->ring[i].lock);
 		spin_lock_init(&priv->ring[i].queue_lock);
+
+		irq = safexcel_request_ring_irq(pdev,
+						EIP197_IRQ_NUMBER(i, is_pci_dev),
+						is_pci_dev,
+						i,
+						safexcel_irq_ring,
+						safexcel_irq_ring_thread,
+						ring_irq);
+		if (irq < 0) {
+			dev_err(dev, "Failed to get IRQ ID for ring %d\n", i);
+			ret = irq;
+			goto err_cleanup_rings;
+		}
+
+		priv->ring[i].irq = irq;
 	}
 
 	atomic_set(&priv->ring_used, 0);
-- 
2.43.0

