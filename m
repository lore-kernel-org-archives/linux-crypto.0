Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.46.229.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797837851;
	b=VRWZ4dU02bwtWb/CYpwd755hrFyHsJ6vejqHtRcIxEMMUSaeRueY81JQ2u4j0UIZvX+9
	 RhgiCt5ke9Dtm1gn95zyoDvfCnbsqwkSMIkRlBYgKlHS584aJQmzGeBKQHWEa3hbW3/i2
	 Qzc3EBFHFfplWPS20qsZ79fhd/37Hv0u2YSyzfpgiMu0nqtJRp3es4i5mgsj079Cr0YZt
	 JbOYGYTpyuAcsV/SwiasAjrBew1mVnQMMoz7DZlG4OD2cxm87DRPJHYBtvduftkRSiI76
	 OvbFDLhJOT5+ltXKQS3n97oq3l2NeHzyZAEGSPnqd3dUtONDRmq56cmf7gmW/vQlMyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837851;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=aT93svAQyA3yO9gGdUIh5z4SgkEX/pst+TeAQkw+/fA=;
	b=ic3aL/Pr9jYCUkuSFN1N2RVhJ3HflQWRDMCfzN82w/0EygL6DYtj8Atj6yri+qpMuPB6
	 rJB84WPJom6oTSjg9sFn3ZsJv6GbaYgisyX7Ms+/h2CfDL5QBEy+IunfWsZmagpZr1Log
	 yo4l0DKiy4BePUAXAS8EjlKEDVT6Y7s0tNU0u+3K3XeBFQHSnvTpF2VCEFyUSUzbkk25E
	 9jHf4uJ49OdODDPO5MG+6B5kAnFnHKHUl7A/B1VKScEsrovc/ZG0xQ/PuJF3QL/bsJtNd
	 jqbzhVG9b/aAAkPru6eHWV5vT00FbAEET+fjEyWyv/zgVAqwF4uhJ5bA0jvik67jdNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=207.46.229.174
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [207.46.229.174])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 43E71606A31A
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 07:24:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43E71606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.50])
	by app2 (Coremail) with UTF8SMTP id IQEQrMDGjsgX1ChrjQQNAA--.33304S2;
	Mon, 21 Dec 2026 15:24:07 +0800 (CST)
Received: from hust.edu.cn (unknown [10.12.191.55])
	by gateway (Coremail) with SMTP id _____wAn01QW1ChrgMYUAA--.4263S2;
	Mon, 21 Dec 2026 15:24:06 +0800 (CST)
From: Lei Guo <M202572300@hust.edu.cn>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Cyrille Pitchen <cyrille.pitchen@atmel.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Lei Guo <M202572300@hust.edu.cn>
Subject: [PATCH] crypto: atmel-sha - clear SHA_FLAGS_BUSY after completing request
Date: Mon, 21 Dec 2026 15:24:05 +0800
Message-ID: <20261221072405.2210965-1-M202572300@hust.edu.cn>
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
X-CM-TRANSID:IQEQrMDGjsgX1ChrjQQNAA--.33304S2
Authentication-Results: app2; spf=neutral smtp.mail=m202572300@hust.ed
	u.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW3WrWxAr1xXF4UGF4rCryxuFg_yoW7Xw17pF
	WftrZFyrs5XF4vqrs7JFW8ZFy3X3ykAFy3Ar4ft393Z3s8Ar18trWSyryfXFWDZas2yF9x
	KF4UJr4UWF1rKrDanT9S1TB71UUUUbDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUQEb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	1q6r43M2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj64x0Y40En7xvr7AKxV
	WxJVW8Jr1lYx0E74AGY7Cv6cx26r4fZr1UJr1lYx0Ec7CjxVAajcxG14v26F4j6r4UJwAm
	72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lc7CjxVAaw2AFwI0_Jw0_GFylc2
	xSY4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_GFW3Jr1UJwCFx2Iq
	xVCFs4IE7xkEbVWUJVW8JwCFI7km07C267AKxVWUtVW8ZwC20s026c02F40E14v26r1j6r
	18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vI
	r41lIxAIcVC0I7IYx2IY67AKxVWUCVW8JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr
	1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvE
	x4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07bOzuZUUUUU=
X-CM-SenderInfo: rpsqjkaxstiio6kx23oohg3hdfq/

atmel_sha_complete() clears SHA_FLAGS_BUSY and calls clk_disable()
without holding dd->lock, and only afterwards reads dd->is_async and
dd->force_complete to decide whether to invoke ahash_request_complete().

As soon as SHA_FLAGS_BUSY is cleared, another CPU running
atmel_sha_handle_queue() can acquire dd->lock, observe the device idle,
dequeue the next queued request, re-enable dd->iclk, and overwrite
dd->is_async = true (and reset dd->force_complete = false) before the
completing CPU reads them:

  CPU 0 (synchronous completion)       CPU 1 (queued request)
  ------------------------------       ----------------------
  atmel_sha_authenc_final_done()
    dd->force_complete = false;
    atmel_sha_complete(dd, 0)
      dd->flags &= ~(SHA_FLAGS_BUSY | ...);
      clk_disable(dd->iclk);
                                       atmel_sha_handle_queue()
                                         spin_lock_irqsave(&dd->lock)
                                         /* sees SHA_FLAGS_BUSY == 0 */
                                         crypto_dequeue_request()
                                         dd->flags |= SHA_FLAGS_BUSY
                                         spin_unlock_irqrestore(&dd->lock)
                                         dd->is_async = true;
      if (dd->is_async || ...)         /* now unexpectedly true */
        ahash_request_complete()
          -> atmel_sha_authenc_complete()
          -> atmel_aes_authenc_final() /* frees req, disables AES clk */
    cb(aes_dev, 0, false)
      -> atmel_aes_authenc_final()     /* second call on freed req */

On the synchronous path added by commit ccbd95b3efbc ("crypto: atmel -
handle authenc requests without plaintext"), this causes a double call
to atmel_aes_authenc_final(), leading to a slab-use-after-free, an
unbalanced clk_disable() warning, and a NULL pointer dereference in
esp6_input_done2():

  BUG: KASAN: slab-use-after-free in atmel_aes_authenc_final+0xa9a/0xd20
  Read of size 8 at addr ffff88810844c080 by task case_11190_poc/75
  CPU: 0 UID: 0 PID: 75 Comm: case_11190_poc Not tainted 7.4.0-rc5+ #1
  Call Trace:
   <IRQ>
   atmel_aes_authenc_final (drivers/crypto/atmel-aes.c:1877)
   ? atmel_sha_authenc_final_done (drivers/crypto/atmel-sha.c:2404)
   atmel_aes_authenc_transfer (drivers/crypto/atmel-aes.c:1830)
   atmel_sha_handle_queue (drivers/crypto/atmel-sha.c:1088)
   atmel_aes_handle_queue (drivers/crypto/atmel-aes.c:929)
   esp6_input (net/ipv6/esp6.c:976)

  Freed by task 75:
   esp6_input_done2 (net/ipv6/esp6.c:761)
   esp_input_done (net/ipv6/esp6.c:857)
   atmel_aes_authenc_final (drivers/crypto/atmel-aes.c:1898)
   atmel_sha_authenc_final_done (drivers/crypto/atmel-sha.c:2404)
   atmel_aes_authenc_transfer (drivers/crypto/atmel-aes.c:1830)
   atmel_sha_handle_queue (drivers/crypto/atmel-sha.c:1088)
   atmel_aes_handle_queue (drivers/crypto/atmel-aes.c:929)
   esp6_input (net/ipv6/esp6.c:976)

The same race also affects atmel_sha_authenc_abort(), which clears
dd->is_async and dd->force_complete to suppress the callback before
calling atmel_sha_complete(), and atmel_sha_authenc_complete(), which
reads authctx->base.dd->is_async inside ahash_request_complete().

Fix this by keeping SHA_FLAGS_BUSY set across clk_disable() and
ahash_request_complete(), and then clearing SHA_FLAGS_BUSY and the other
per-request flags under dd->lock before scheduling queue_task.  No
caller of atmel_sha_complete() holds dd->lock, and dd->lock is not held
during ahash_request_complete(), so synchronous re-submission from the
completion callback simply queues the request and lets queue_task drain
it without deadlocking.

Verified on 7.4.0-rc5+ with KASAN: the unpatched kernel reproduces the
use-after-free, clk warning, and esp6_input_done2() panic under
concurrent authenc and hmac(sha256) traffic; with this fix, extended
stress runs complete with zero errors and drivers/crypto/atmel-sha.o
builds cleanly with W=1.

Fixes: a29af939b24d ("crypto: atmel-sha - update request queue management to make it more generic")
Cc: stable@vger.kernel.org
Signed-off-by: Lei Guo <M202572300@hust.edu.cn>
---
 drivers/crypto/atmel-sha.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/crypto/atmel-sha.c b/drivers/crypto/atmel-sha.c
index d0216e3c5c76c..8bd3b5026c43b 100644
--- a/drivers/crypto/atmel-sha.c
+++ b/drivers/crypto/atmel-sha.c
@@ -283,16 +283,19 @@ static inline void atmel_sha_write(struct atmel_sha_dev *dd,
 static inline int atmel_sha_complete(struct atmel_sha_dev *dd, int err)
 {
 	struct ahash_request *req = dd->req;
-
-	dd->flags &= ~(SHA_FLAGS_BUSY | SHA_FLAGS_FINAL | SHA_FLAGS_CPU |
-		       SHA_FLAGS_DMA_READY | SHA_FLAGS_OUTPUT_READY |
-		       SHA_FLAGS_DUMP_REG);
+	unsigned long flags;
 
 	clk_disable(dd->iclk);
 
 	if ((dd->is_async || dd->force_complete) && req->base.complete)
 		ahash_request_complete(req, err);
 
+	spin_lock_irqsave(&dd->lock, flags);
+	dd->flags &= ~(SHA_FLAGS_BUSY | SHA_FLAGS_FINAL | SHA_FLAGS_CPU |
+		       SHA_FLAGS_DMA_READY | SHA_FLAGS_OUTPUT_READY |
+		       SHA_FLAGS_DUMP_REG);
+	spin_unlock_irqrestore(&dd->lock, flags);
+
 	/* handle new request */
 	tasklet_schedule(&dd->queue_task);
 

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
-- 
2.43.0

