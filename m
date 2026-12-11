Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988215;
	b=zliZkGU4FSXh4oVggF4cOr6CWzAPsTkjpW4hHFK/u+/BOP1WRfl3RbWtReCEXjKdIqkd
	 eZFHRTSXioNi1ab3bMbZ1N7xwK1fJ1zTGTceBIkAqPwfV0S1Jn7T+mjoid+PfjgooWB10
	 DwmVvyRNky8GAQ7EA1QbDQqE1EFhMAQjJ8sdEY51xK32KZBoNe/yiyuV6tc9bEv5nY/vD
	 sQu31O6eGuTt0LIsEvcJB/ijnvfQsLCku4fvIasC6QlUrfRBap9bNc64lyAopCfDfmHgL
	 9tu9KvMwVUA90nzA3Vxv2gBJ2O3lMpPcHpoMS5lD8H8hSfxW2lTeVTEWrpq16CeUoRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988215;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=64yDgEGiOnMk7gSWv0vMjUJa3JTIl1VXLHxneScymsI=;
	b=GCBC0pqt0/kqpoCC1eGlWF11sfktxMSGKrpBxkE4aHfKP1s2uHjgek3xsq5UldVLw9Sp
	 5mtNBMKt80tB3GKYIDDbOiZEf8gW1S5DQPSuz7Dh/bag6ojEcCgev2GN1Y84gny/55uG+
	 ZrbRJz6JcAswPojrn9cQ6xMIslo3lqpuyshHH6y5YKLwqUKgZmZyOcot/lKoCFG7VRgKn
	 0hgZaFslJ9pwmV8Xw1aVErJtEz3+2Io4pcCBm/KG1X0cc8tTmRHKzMbMeWGd5qQwJXmUS
	 wEVXyTc7rZ6uwtQ/6estWwDVKpCUqvHKTKN24o9RMsktv6RoWBEcvhFDJTAW1mw4s5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=F+octztS;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2604606A31A;
	Fri, 11 Dec 2026 11:23:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2604606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=F+octztS
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709a6421d;
	Fri, 11 Dec 2026 19:23:29 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Antoine Tenart <atenart@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] crypto: inside-secure - init ring work and locks before the IRQ
Date: Fri, 11 Dec 2026 19:23:17 +0800
Message-ID: <20261211112320.958603-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-263075@kernel.org>
References: <sashiko-outbox-263075@kernel.org>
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
X-HM-Tid: 0aa264d8080103a1kunmc4eaf09fd854f
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGk1DVhofHUIeSU5DQh9CHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=F+octztSRZRjsM69DK9WL/K39N0jjmCmO6oLgypIvc+Zb+CL2peDgkmkol9nPo1MwoAaVePnqxv+0+Hp3/w3OH7ObKvSMbaH6b6Iel0fC6xfCcii5JqnpOcgHkxhBGMZdSZhuKP0iXzt5TS2Pw3d2b7Vj1BJdfJg7BUuq91qmJY=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=64yDgEGiOnMk7gSWv0vMjUJa3JTIl1VXLHxneScymsI=;
	h=date:mime-version:subject:message-id:from;

safexcel_probe_generic() registers each ring threaded interrupt with
devm_request_threaded_irq() before it initializes priv->ring[i].workqueue,
INIT_WORK(&priv->ring[i].work_data.work, ...), crypto_init_queue() and the
ring spinlocks.  The device clocks are already enabled and the ring
interrupts are only masked later in safexcel_hw_init(), so an interrupt
that arrives once the handler is registered runs
safexcel_irq_ring_thread() against the zeroed ring:
safexcel_handle_result_descriptor() takes the uninitialized
priv->ring[ring].lock and queue_work() is called with a NULL workqueue.

Even with the ring initialized, the handler can still run before
safexcel_hw_init() has masked the ring interrupts and cleared the
processed counters; a pending result descriptor then makes
safexcel_handle_result_descriptor() consume a request entry that was
never queued.

Move the per-ring initialization ahead of the interrupt registration,
and mask the ring interrupt and clear the CDR/RDR processed counters
before requesting the IRQ, so the handler can only see a cleared ring.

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
 drivers/crypto/inside-secure/safexcel.c | 36 +++++++++++++++----------
 1 file changed, 22 insertions(+), 14 deletions(-)


V1 -> V2: Also mask the ring interrupts and clear the CDR/RDR processed
    counters before devm_request_threaded_irq(), as suggested by the
    sashiko review: a pending RDR result survives the work/lock ordering
    fix and makes the threaded handler consume an entry that was never
    queued.

Link: https://lore.kernel.org/r/20261211093327.599174-1-yuanfuxie@stu.pku.edu.cn

Builds are warning-free with W=1 and default options on v7.3 (module and
the libdes/md5 helpers built in the v7.3 tree); checkpatch --strict
reports no errors or warnings (only CamelCase checks for the existing
EIP197 macros).

The original window (uninitialized ring work) still reproduces 3/3 on the
unmodified driver, and the v1 ordering change passes it 1/1.  To exercise
the remaining RDR-count window, the test stub was extended to report one
pending processed packet (RDR0 PROC_COUNT = 1 << 24); with the same
interrupt injection after devm_request_threaded_irq(), the v1 ordering
change crashes in safexcel_irq_ring_thread() (1/1,
repro/logs/06-v1-residual.log), while this version runs the handler in the
window without any report (1/1,
repro/logs/08-v2-residual-negative-sysrqb.log).  The VM is ended with
SysRq-b after the test because the software injection upsets the
clocksource watchdog on the triggering CPU; the same noise appears in
earlier runs.  Reproducer available on request.

diff --git a/drivers/crypto/inside-secure/safexcel.c b/drivers/crypto/inside-secure/safexcel.c
index c8b559bf084f..cbe569f530f4 100644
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
@@ -1678,6 +1664,28 @@ static int safexcel_probe_generic(void *pdev,
 
 		spin_lock_init(&priv->ring[i].lock);
 		spin_lock_init(&priv->ring[i].queue_lock);
+
+		writel(GENMASK(31, 0),
+		       EIP197_HIA_AIC_R(priv) + EIP197_HIA_AIC_R_ENABLE_CLR(i));
+		writel(EIP197_xDR_PROC_CLR_COUNT,
+		       EIP197_HIA_CDR(priv, i) + EIP197_HIA_xDR_PROC_COUNT);
+		writel(EIP197_xDR_PROC_CLR_COUNT,
+		       EIP197_HIA_RDR(priv, i) + EIP197_HIA_xDR_PROC_COUNT);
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

