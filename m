Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797083614;
	b=1KOkmhJwvLW3Z2gslJHu/zOPU34axHKTfLf6dqoCtUzM+Meqc8k3nDEvJxyw97cNwv9q
	 UAIYMQBkurrXMK8c/LEaRxgXBiEZgYwCn8uaRy//HVG+8r5n/6IWwNyf73SbN29P/q73L
	 M1MaEKiWPkJrdFg9MSU+pxvjAbRfHG7tovsw2yIXNSz6+e08ix4dPZA6+uv5cWFw+EheU
	 Y3KTevVeYMEfkJOps5pMiC6tUB5knwuyWRRiX2+WvMFcsfaIdANA93opRUkXAyh/rpQHY
	 0w8sB1C/7Wvec4shU52VqFEFYfEBt7Y6tWP7/5z0d7RWo/+N3p4mzWMlKb0FmQJpxNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797083614;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:In-Reply-To:
	 References:To:Cc:X-Mailer:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=wTK4JVIDuC5aZrBL/yCqeKjqhmDebAqpJQIY/ez8nu0=;
	b=Iei05AdGB/PqAgS/z0q0546rkk62cx/PEDrG58T/3gJw4+/ktQXY5U36ONriE+wTFpQH
	 4HoXbd5gqaF/llzV8cWgFtCSx+U8vSjVRsK72oyjr/VlAdvTykvpLb0xjdjTd1LrwRayh
	 2s4ecHC6drRGXFnm9lT0xzaitUD8aS2fHvznJdEdFwepcLpHcbcxvPslCi6DJPYEbIgDS
	 ZLUTxM8UqOgLAPV+kFzMELv3b2c9bUu7pf9xd3AB3wNIbfUth+LoHKnM2MgyqZelbcdvE
	 94bHzKBxQMMAVvrkjklsiww9chMab5jqOVHWq6w9DRhai2ca9Sl+nhPwMWB5s7O048A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=HV2+hLwH;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A40B9606A31A;
	Sat, 12 Dec 2026 13:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A40B9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=HV2+hLwH
Received: from [127.0.1.1] (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70afe673a;
	Sat, 12 Dec 2026 21:53:25 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Date: Sat, 12 Dec 2026 21:53:26 +0800
Subject: [PATCH v2] crypto: s5p-sss: init tasklets before requesting the
 IRQ
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-b175-v2-v2-1-fc367613427c@stu.pku.edu.cn>
X-B4-Tracking: v=1; b=H4sIANVRHWsC/z3MQQqDMBCF4avIrJuQjLFRV71HcWF1rEMhSmJEE
 e/e1EWX/+PxHRDIMwWoswM8rRx4cinwlkE3tu5NgvvUgArvGjWKl7aFWFGgMkopU9i27CG9Z08
 Db5f0bFKPHJbJ7xe86t/6N1RuDFqJpa3ySgst9ti6IW5Mj7BEOX+ipD7KzkFznucX8wk6cKMAA
 AA=
In-Reply-To: <20261212034427.2879391-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212034427.2879391-1-yuanfuxie@stu.pku.edu.cn>
To: vz@mleia.com, herbert@gondor.apana.org.au, linux-crypto@vger.kernel.org, 
 krzk@kernel.org, davem@davemloft.net, linux-samsung-soc@vger.kernel.org
Cc: stable@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.13.0
X-HM-Tid: 0aa26a87a96e03a1kunm61ade03911e0d9
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGB9DVk1LQk1LHk9JSx9DGVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=HV2+hLwHM9QMNwsbwNYuLVo24wkHnhiVwlm8Mtj94dSHNIjprTadDsXyUjwZq9mgoBZSi3GXQqAB1chLR3YmUQm5k5KPitwe9Uv4Z2GCZo29rhn5zikQkb6HPWd+d8z9UvFxt4K4HPM8kWuPzYKCOSHPY2eYPUGIJw51KDzGyzI=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=wTK4JVIDuC5aZrBL/yCqeKjqhmDebAqpJQIY/ez8nu0=;
	h=date:mime-version:subject:message-id:from;

s5p_aes_probe() requests the feed control interrupt at
drivers/crypto/s5p-sss.c:2221 and initialises pdata->tasklet and
pdata->hash_tasklet only afterwards (:2234 and :2247). The action is
published inside request_threaded_irq(): __setup_irq() stores it at
kernel/irq/manage.c:1796 before the call returns. The natural window is
only the rest of that setup and a few assignments, but
s5p_aes_interrupt() can run while both tasklets are still zeroed.

pdata comes from devm_kzalloc_obj() (:2142), so hash_tasklet.func is
NULL. When FCINTSTAT reports HDONEINT or HPARTINT, s5p_aes_interrupt()
sets hx_end and calls tasklet_schedule(&dev->hash_tasklet) (:752-753).
tasklet_schedule() only tests TASKLET_STATE_SCHED, so the zeroed tasklet
is queued and tasklet_action_common() calls t->func(t->data) through a
NULL pointer. The fault is in interrupt context, so the oops is followed
by a kernel panic even with panic_on_oops=0. Reaching this needs one of
those status bits set when the line is unmasked, for example left over
from a warm reboot, kexec or a rebind.

With the unmodified driver on 7.4-rc6 (KASAN and lockdep), an interrupt
delivered in that window produces:

 BUG: kernel NULL pointer dereference, address: 0000000000000000
 #PF: supervisor instruction fetch in kernel mode
 Oops: Oops: 0010 [#1] SMP KASAN NOPTI
 RIP: 0010:0x0
 Call Trace:
  <TASK>
  tasklet_action_common+0x187/0x200
  handle_softirqs+0x133/0x5f0
  run_ksoftirqd+0x33/0x60
  smpboot_thread_fn+0x156/0x490
  kthread+0x1dc/0x220
  ret_from_fork+0x3ca/0x530
  ret_from_fork_asm+0x1a/0x30
  </TASK>

Initialise both tasklets, both queues, platform_set_drvdata() and s5p_dev
before the interrupt is requested. The hash tasklet and queue are
initialised unconditionally: the handler schedules them whenever hx_end
is set, regardless of pdata->use_hash, so leaving them inside the use_hash
branch would still leave them zeroed when the hash algorithms are not
registered. Kill both tasklets unconditionally on probe failure and
removal for the same reason, but only after the algorithms that can
reach them are unregistered: tasklet_kill() does not stop a later
tasklet_schedule(), so a request still reachable through the registered
ahash algorithms could reschedule the hash tasklet after the kill and
the callback would then run after pdata has been freed. The probe error
path already unwinds in that order, err_hash unregisters the ahash
algorithms before err_algs kills the tasklets.

Fixes: c2afad6c6105 ("crypto: s5p-sss - Add HASH support for Exynos")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Changes in v2:
- In s5p_aes_remove(), kill hash_tasklet only after
  crypto_unregister_ahashes(), so no hash request can reschedule it between
  the kill and the unregister.
- Keep the v1 reorder: both tasklets and the hash queue are initialized
  before devm_request_threaded_irq().

Link to v1: https://lore.kernel.org/r/20261212034427.2879391-1-yuanfuxie@stu.pku.edu.cn

Testing: v2 was re-run with the probe-window PoC: the trigger fired inside the widened window and the v2 module produced no target signature (the v1 base still oopsed in tasklet_action_common()). The remove path is not exercised by this PoC.

A reproducer is available privately on request.
---
 drivers/crypto/s5p-sss.c | 27 +++++++++++++--------------
 1 file changed, 13 insertions(+), 14 deletions(-)

diff --git a/drivers/crypto/s5p-sss.c b/drivers/crypto/s5p-sss.c
index d06419c75f54..43b148277fe4 100644
--- a/drivers/crypto/s5p-sss.c
+++ b/drivers/crypto/s5p-sss.c
@@ -2218,14 +2218,6 @@ static int s5p_aes_probe(struct platform_device *pdev)
 		dev_warn(dev, "feed control interrupt is not available.\n");
 		goto err_irq;
 	}
-	err = devm_request_threaded_irq(dev, pdata->irq_fc, NULL,
-					s5p_aes_interrupt, IRQF_ONESHOT,
-					pdev->name, pdata);
-	if (err < 0) {
-		dev_warn(dev, "feed control interrupt is not available.\n");
-		goto err_irq;
-	}
-
 	pdata->busy = false;
 	pdata->dev = dev;
 	platform_set_drvdata(pdev, pdata);
@@ -2233,6 +2225,17 @@ static int s5p_aes_probe(struct platform_device *pdev)
 
 	tasklet_init(&pdata->tasklet, s5p_tasklet_cb, (unsigned long)pdata);
 	crypto_init_queue(&pdata->queue, CRYPTO_QUEUE_LEN);
+	tasklet_init(&pdata->hash_tasklet, s5p_hash_tasklet_cb,
+		     (unsigned long)pdata);
+	crypto_init_queue(&pdata->hash_queue, SSS_HASH_QUEUE_LENGTH);
+
+	err = devm_request_threaded_irq(dev, pdata->irq_fc, NULL,
+					s5p_aes_interrupt, IRQF_ONESHOT,
+					pdev->name, pdata);
+	if (err < 0) {
+		dev_warn(dev, "feed control interrupt is not available.\n");
+		goto err_irq;
+	}
 
 	for (i = 0; i < ARRAY_SIZE(algs); i++) {
 		err = crypto_register_skcipher(&algs[i]);
@@ -2244,10 +2247,6 @@ static int s5p_aes_probe(struct platform_device *pdev)
 	}
 
 	if (pdata->use_hash) {
-		tasklet_init(&pdata->hash_tasklet, s5p_hash_tasklet_cb,
-			     (unsigned long)pdata);
-		crypto_init_queue(&pdata->hash_queue, SSS_HASH_QUEUE_LENGTH);
-
 		for (hash_i = 0; hash_i < ARRAY_SIZE(algs_sha1_md5_sha256);
 		     hash_i++) {
 			struct ahash_alg *alg;
@@ -2268,12 +2267,12 @@ static int s5p_aes_probe(struct platform_device *pdev)
 
 err_hash:
 	crypto_unregister_ahashes(algs_sha1_md5_sha256, hash_i);
-	tasklet_kill(&pdata->hash_tasklet);
 	res->end -= 0x300;
 
 err_algs:
 	crypto_unregister_skciphers(algs, i);
 	tasklet_kill(&pdata->tasklet);
+	tasklet_kill(&pdata->hash_tasklet);
 
 err_irq:
 	clk_disable_unprepare(pdata->pclk);
@@ -2297,9 +2296,9 @@ static void s5p_aes_remove(struct platform_device *pdev)
 					  ARRAY_SIZE(algs_sha1_md5_sha256));
 
 		pdata->res->end -= 0x300;
-		tasklet_kill(&pdata->hash_tasklet);
 		pdata->use_hash = false;
 	}
+	tasklet_kill(&pdata->hash_tasklet);
 
 	clk_disable_unprepare(pdata->pclk);
 

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261212-b175-v2-204000457a8d

Best regards,
-- 
Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

