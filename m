Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047078;
	b=03BKvVES1jJkJZno86+PB00rxrLEDtgXXE7F0yy8RUPBPyYbkxN5QGPEcUMYd0YhNDjw
	 mr5BGnMc3GlSfKL4iunPd2/6xK79KVErAQA8H8vrYy/jEtYyb/IclP27hBzTKvZMco9gt
	 3luKCLU05d/jVqrLHRrrj55m7yEwVYhdo9QPs/3lmIpkNuARNNQ5Bb12gIR7gggBNIfBd
	 5ngwhzem2o6SmYG3VJEeTaoKoR6zuWE9Mpp4IRs0mo0Y8n3GexGqBRIIphRpKScPiDNob
	 8Bs7zD7kgHNtYv9TsxSlz3Ap9GQ7bvWwp1UiIFjETPU00FzQlFKSY3cmz/379Bnnlsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047078;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=++jxMagERySxgnMF28wjWzDmblJOZEwspCPkbJ8CETo=;
	b=UspNMY6pg8AS0ZuCWKfnhj2h4oXalQOLa0EPo8qc23XEcVJGtKPb41u+9h9tslv969Zw
	 2UXI3UWchg5rlKeIaC2qYyG9d617lgwQDrUog8P5HavDkUwbyv67eT9h/4ZxgZve7Zq61
	 htPYz44qdR6UTfiEozD3izNeyFoEMS8e5Ur0cJlAoZYZyA+F5BFhU8gSlRO1e2d6fyx7p
	 z7gmelP2neIRIPuY4AXeo2xqB95CimtBqYALL6QcHLATg0U75uWqPbMUWavI7HlDEF4L9
	 x8133p9mgjWgp8CxbkTSaJcib+tYnLPPCznys+uDh03bzINjSYI8SKdr1wnEwCC8ULg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Lr38xhry;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2718C606A31A;
	Sat, 12 Dec 2026 03:44:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2718C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Lr38xhry
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a96a971;
	Sat, 12 Dec 2026 11:44:32 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Vladimir Zapolskiy <vz@mleia.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	linux-samsung-soc@vger.kernel.org,
	linux-crypto@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] crypto: s5p-sss: init tasklets before requesting the IRQ
Date: Sat, 12 Dec 2026 11:44:26 +0800
Message-ID: <20261212034427.2879391-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2685a370403a1kunm7f6eefad1005ea
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTk4ZVhofTB5MGExPGUpDTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Lr38xhrywmJMwh836jTVXBh8vlmk6H1hCyPYfzvroLvB4dFjnUNJjOsqPdQUr6x8wlalJ0g01QxFyNvKaJ3WE227O5Oj/hV8VqGkx3Xh1VB1pUO3CAImtT6Isn7ERQbwAVi6Z6LDdLmgrgooc+jNxmXk7OzCdl5pPoEpS77a1TQ=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=++jxMagERySxgnMF28wjWzDmblJOZEwspCPkbJ8CETo=;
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
removal for the same reason.

Fixes: c2afad6c6105 ("crypto: s5p-sss - Add HASH support for Exynos")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/crypto/s5p-sss.c | 27 +++++++++++++--------------
 1 file changed, 13 insertions(+), 14 deletions(-)

Tested in a QEMU guest on a 7.4-rc6 debug kernel with KASAN and lockdep,
with s5p-sss built unmodified from that tree and bound to a stub platform
device that reports HDONEINT. The natural window is a few instructions
wide; a kretprobe on devm_request_threaded_irq stretched it to 2 s so the
interrupt could land in it, and no run without the kretprobe was tried.
The unmodified module oopsed and panicked in tasklet_action_common() in all
five runs: four with CONFIG_CRYPTO_DEV_EXYNOS_HASH forced on for the build,
one with it off. With this patch applied the test raised 11 interrupts in
each of two runs, three of them in the window with the option on and four
with it off; both completed with no report. The unpatched and patched
modules built without new warnings on 7.4-rc6, with W=1 and with the
default flags; checkpatch --strict is clean. The patch applies to master
b3b75d4f18c4 and the order is unchanged there.

A reproducer is available privately on request.

diff --git a/drivers/crypto/s5p-sss.c b/drivers/crypto/s5p-sss.c
index d06419c75f54..7617f0397c9c 100644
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
@@ -2292,12 +2291,12 @@ static void s5p_aes_remove(struct platform_device *pdev)
 	crypto_unregister_skciphers(algs, ARRAY_SIZE(algs));
 
 	tasklet_kill(&pdata->tasklet);
+	tasklet_kill(&pdata->hash_tasklet);
 	if (pdata->use_hash) {
 		crypto_unregister_ahashes(algs_sha1_md5_sha256,
 					  ARRAY_SIZE(algs_sha1_md5_sha256));
 
 		pdata->res->end -= 0x300;
-		tasklet_kill(&pdata->hash_tasklet);
 		pdata->use_hash = false;
 	}
 
-- 
2.43.0

