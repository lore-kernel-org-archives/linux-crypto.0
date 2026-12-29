Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798538015;
	b=LvzjFvLqDCKfdI+KhiN42NljidKPRA0WPOod6P2CSyn3amJv/9nyOShebuyXNlWk2yUb
	 I3tg2jk/a/AbbelFu40k6iiUXDC4NAs+qsXdiq9PtNzKYX7VBKIQHWRdPfj2xYGxeiZog
	 L5+pdH8e8rBG4Y/iEnMEU5B7KYkN679HmrKRAv1gQAR60752X0xmW3KzUoem5HyBiEzN1
	 aS99/RqxFDdfmj+QPYBBHDoEb3lZw6ePUtat1UtO8h22PlBQmkM9Lcs36bjFcDjuwA7ba
	 JHTY13BkQf1bQxeOxQV9JWf4ktg0vwdQq4mU1Ju1qSz7BFcsmJ9fcPNt2VpGkTnxCOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798538015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=w6Ci7v/zY0XBapHvlN9cpyUIKFdvLOMVPUHsxehmo7E=;
	b=HZI6V7RtpyT1ES2pXFIwBF/jES7nwAsSbHNOtb0vPTsqMPDuGBkmgm5pH6wMJ/Q7SnC5
	 D1TZjP+GHG+gMlngwhD9O/X+I3YhLrzGN2PYuDt7eI7uBtUJI9yXEwIy1wNL7HFj6bJax
	 2luf/1podEn7hzVLZTHRjY2IlXjRbqFuswzQRpla563HOVhic1zx6DAmI4qOedg/3cBN9
	 Wl4ReAnoGWxtXUm3SnJBZc2QPH+c3IiDe1YyoxYB1NxbdJuAicj8lyrcrRI/8nivg4jQX
	 Up8JwXmFVPjX2eSrrBg+VrmVREwpiL8pC7cG6KOKBy1w/nYww+0MZzmS6GSPCMmRu2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BidaSqTx;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84914606A335
	for <linux-crypto@vger.kernel.org>; Tue, 29 Dec 2026 09:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84914606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BidaSqTx
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce3f051738eso3598209a12.2
        for <linux-crypto@vger.kernel.org>; Tue, 29 Dec 2026 01:53:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798538015; x=1799142815; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=w6Ci7v/zY0XBapHvlN9cpyUIKFdvLOMVPUHsxehmo7E=;
        b=BidaSqTxWV/LxElPnQMDOSzu5joPpOHxSdYva5avqVZ0QqLs9/iLWqdpfafjTIVhaQ
         gQFmQ1j+37SRyu2GVH3lNRiEJTlz3bH3kN5GoY5mhQGrQChh9f+oyGXmMcjXvnObuADs
         gONCNTo64R7kAnCuwcPHvc3HUXqt6mdBodgfTKKrcyealcNg//BQF7Y+pG+nAMe1dYGG
         26Idc+Pz5lxWt0AcVPcrhfTptN754fFk62/kc4HceSiYCbPKFGWqVkJe9i4Ue/voKeqk
         ZgS+tCBQY1SArfK0OWy6BgzLftFSWsqu8okXxdxBzVaSPwBaUCTvKmxqCitu3AveENUx
         OYow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798538015; x=1799142815;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w6Ci7v/zY0XBapHvlN9cpyUIKFdvLOMVPUHsxehmo7E=;
        b=YwfTy7qHkUc0j2ZoFC5MLSQGRETpVHcrcgm2HEMLuJnsABvdhdzCjEzMzWWQaTPtyt
         cknvPe9KQr+V9U5Yffxa9iN9cJTp48fJy1W2ELK9CoYOexTF68jFxlOnxoheYYogRzGW
         bkRjWwWmzeBsKVSKCTwFopbXU3wPZJaAIOR/Yp6qGgpOxKg2qzlElpUUW+FaUkWM97gN
         ocjC6ZHSTrDtt8lGliSjYdWXtMR/yDCi3/Cv8zCQ4byBzTpKAOrQQiUIGs2osiNshqfm
         BEYTk8JH6cQvFRkVeblDlgQRPbi6R6WMyjNBnx5OCyjT9Q64pc2vn7lQRZ88CDp6c9B5
         MPsw==
X-Gm-Message-State: AB4q+uHW7Wjora50YT9BTb4kDw6fgcxendRPkZRms4oQFtgF0sBo5ydT
	j9E5DWarrAoDC1TzSCJJ2gvhnzWOd9T0mV3590KxrS2SRNHSwBYIQyzrRtLR8RzMhPg=
X-Gm-Gg: AZFdTZffDcioxRBbkgZyD5B8/dDn6IXp1bzKPoUR1d+MYbJ4lRjutE1ETWtev8unUnc
	xtNvE4aflOc+Luyx5dkDFf4Qv6STfm8Xs4LksC/GGVZKr5RACIxDccKfKYXxfH7Xh6fqgrOzjPz
	bDCae/wtf1858lPI2Y7TuPB6/dDKuQWsCTCouHqaPnMHqu6YbV8vsTst7JIT6pXFUwvFWOEDHv3
	7RQa5vdtmbg8qLC1giQO9jjgvE5QhQflo4CrAyN6jLrAzy9viA8g2oQDe3PWQni8hK0MyxC4g+J
	rzPy1COEzOFJceZDvB0cOSCVS/WaxMuip3QyDb2dbK/EGJ6oZ7iJtH/ZfqmeYXqF04wprjYxe5+
	EOr/maERm20LzU1LDWJcnotUDzbgiz+vMN26cK3fqRM8FucAO2E4CRH/YsqeJGz7NB8QAw82meg
	gVjwLZkIlFi57c/VnaFHEOzErJiv3OyS2ZRr0RZNJlFrfFjXVIQ8Jz/Kz3zznkozVnIQn7Y96aP
	IhIphELGuqJBjRM69teNG20tzzTngR44MUonQWNuJmpNVzQ3LaWI5sBenUAlTOEJ7rGBTxmGkob
	oaec48PL1r7/R59BzLdjWHIo9R2vuEE6yBCzPqH6A5x0GVm8xObWi8d29WOzhtnPXA==
X-Received: by 2002:a17:90a:e7d0:b0:3b9:b93b:93cc with SMTP id 98e67ed59e1d1-3bbbb7bf457mr17775420a91.32.1798538014631;
        Tue, 29 Dec 2026 01:53:34 -0800 (PST)
Received: from dell (n220246052102.netvigator.com. [220.246.52.102])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc3cbbeca6sm22208048a91.0.2026.12.29.01.53.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:53:34 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Antoine Tenart <atenart@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] crypto: safexcel - disable ring IRQs before destroying workqueues
Date: Tue, 29 Dec 2026 17:53:30 +0800
Message-ID: <20261229095330.2923135-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

safexcel_request_ring_irq() registers per-ring threaded IRQ handlers via
devm_request_threaded_irq(), and safexcel_irq_ring_thread() queues work
onto priv->ring[ring].workqueue (and safexcel_handle_inv_result() can
also queue onto any other ring's workqueue via safexcel_select_ring()).
Because the IRQs are devm-managed, they remain active until after the
remove callback returns.

safexcel_remove() resets the ring base addresses, disables clocks, and
destroys the ring workqueues without disabling or synchronizing the ring
IRQs first, allowing an active ring IRQ thread to queue work onto a
freed workqueue:

  BUG: KASAN: slab-use-after-free in __queue_work
  queue_work_on
  safexcel_irq_ring_thread
  irq_thread_fn

safexcel_pci_remove() likewise destroys the ring workqueues without
disabling ring IRQs or clearing their affinity hints.

Add a two-pass safexcel_cleanup_rings() helper that first disables all
ring IRQs and clears their affinity hints across all rings before
cancelling pending dequeue work and destroying the ring workqueues,
closing both the same-ring and cross-ring UAF windows. Reset the
hardware rings (also disabling the DFE/DSE ring threads and ring AIC
interrupts) only after all ring workqueues have been torn down and
before disabling clocks, so drained or running dequeue work cannot
trigger DMA against zeroed ring base addresses. Use the same teardown
helper in safexcel_probe_generic()'s error paths.

The issue was found with an experimental static analysis tool we are
developing, confirmed by manual code review, and reproduced under KASAN
in QEMU with mocked hardware registers.

Fixes: 1b44c5a60c13 ("crypto: inside-secure - add SafeXcel EIP197 crypto engine driver")
Fixes: 625f269a5a7a ("crypto: inside-secure - add support for PCI based FPGA development board")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v2:
- Split ring teardown into a two-loop safexcel_cleanup_rings() helper so
  all ring IRQs are disabled and synchronized before any ring workqueue
  is destroyed, preventing cross-ring queue_work() UAF via
  safexcel_handle_inv_result() -> safexcel_select_ring().
- Cancel pending dequeue work with cancel_work_sync() before
  destroy_workqueue() and call safexcel_hw_reset_rings() (also disabling
  DFE/DSE threads and ring AIC interrupts) only after all ring
  workqueues are destroyed and before disabling clocks, avoiding DMA to
  address 0 when ring base addresses are zeroed.
- Describe how the issue was found and verified.

v1: https://lore.kernel.org/r/20261229044835.2617900-1-0xbeac@gmail.com

Notes:
  Compile-tested with `make W=1 drivers/crypto/inside-secure/safexcel.o`
  (0 warnings). Reproduced the slab-use-after-free in an x86_64 KASAN QEMU
  guest using an out-of-tree DT overlay test module with mocked MMIO, and
  verified 10/10 iterations pass cleanly with v2 applied. Not tested on
  physical EIP97/EIP197 hardware.

 drivers/crypto/inside-secure/safexcel.c | 63 ++++++++++++++++---------
 1 file changed, 42 insertions(+), 21 deletions(-)

diff --git a/drivers/crypto/inside-secure/safexcel.c b/drivers/crypto/inside-secure/safexcel.c
index c8b559bf084f..4665b0c42e63 100644
--- a/drivers/crypto/inside-secure/safexcel.c
+++ b/drivers/crypto/inside-secure/safexcel.c
@@ -1381,6 +1381,27 @@ static void safexcel_init_register_offsets(struct safexcel_crypto_priv *priv)
 	}
 }
 
+static void safexcel_hw_reset_rings(struct safexcel_crypto_priv *priv);
+
+static void safexcel_cleanup_rings(struct safexcel_crypto_priv *priv)
+{
+	int i;
+
+	for (i = 0; i < priv->config.rings; i++) {
+		if (priv->ring[i].irq) {
+			disable_irq(priv->ring[i].irq);
+			irq_set_affinity_hint(priv->ring[i].irq, NULL);
+		}
+	}
+
+	for (i = 0; i < priv->config.rings; i++) {
+		if (priv->ring[i].workqueue) {
+			cancel_work_sync(&priv->ring[i].work_data.work);
+			destroy_workqueue(priv->ring[i].workqueue);
+		}
+	}
+}
+
 /*
  * Generic part of probe routine, shared by platform and PCI driver
  *
@@ -1685,33 +1706,42 @@ static int safexcel_probe_generic(void *pdev,
 	ret = safexcel_hw_init(priv);
 	if (ret) {
 		dev_err(dev, "HW init failed (%d)\n", ret);
-		goto err_cleanup_rings;
+		goto err_reset_rings;
 	}
 
 	ret = safexcel_register_algorithms(priv);
 	if (ret) {
 		dev_err(dev, "Failed to register algorithms (%d)\n", ret);
-		goto err_cleanup_rings;
+		goto err_reset_rings;
 	}
 
 	return 0;
 
-err_cleanup_rings:
-	for (i = 0; i < priv->config.rings; i++) {
-		if (priv->ring[i].irq)
-			irq_set_affinity_hint(priv->ring[i].irq, NULL);
-		if (priv->ring[i].workqueue)
-			destroy_workqueue(priv->ring[i].workqueue);
-	}
+err_reset_rings:
+	safexcel_cleanup_rings(priv);
+	safexcel_hw_reset_rings(priv);
+	return ret;
 
+err_cleanup_rings:
+	safexcel_cleanup_rings(priv);
 	return ret;
 }
 
 static void safexcel_hw_reset_rings(struct safexcel_crypto_priv *priv)
 {
-	int i;
+	int i, pe;
+
+	for (pe = 0; pe < priv->config.pes; pe++) {
+		/* Disable command and result descriptor ring threads */
+		writel(0, EIP197_HIA_DFE_THR(priv) + EIP197_HIA_DFE_THR_CTRL(pe));
+		writel(0, EIP197_HIA_DSE_THR(priv) + EIP197_HIA_DSE_THR_CTRL(pe));
+	}
 
 	for (i = 0; i < priv->config.rings; i++) {
+		/* Disable ring interrupts */
+		writel(GENMASK(31, 0),
+		       EIP197_HIA_AIC_R(priv) + EIP197_HIA_AIC_R_ENABLE_CLR(i));
+
 		/* clear any pending interrupt */
 		writel(GENMASK(5, 0), EIP197_HIA_CDR(priv, i) + EIP197_HIA_xDR_STAT);
 		writel(GENMASK(7, 0), EIP197_HIA_RDR(priv, i) + EIP197_HIA_xDR_STAT);
@@ -1798,18 +1828,13 @@ err_core_clk:
 static void safexcel_remove(struct platform_device *pdev)
 {
 	struct safexcel_crypto_priv *priv = platform_get_drvdata(pdev);
-	int i;
 
 	safexcel_unregister_algorithms(priv);
+	safexcel_cleanup_rings(priv);
 	safexcel_hw_reset_rings(priv);
 
 	clk_disable_unprepare(priv->reg_clk);
 	clk_disable_unprepare(priv->clk);
-
-	for (i = 0; i < priv->config.rings; i++) {
-		irq_set_affinity_hint(priv->ring[i].irq, NULL);
-		destroy_workqueue(priv->ring[i].workqueue);
-	}
 }
 
 static const struct safexcel_priv_data eip97ies_mrvl_data = {
@@ -1966,13 +1991,9 @@ static int safexcel_pci_probe(struct pci_dev *pdev,
 static void safexcel_pci_remove(struct pci_dev *pdev)
 {
 	struct safexcel_crypto_priv *priv = pci_get_drvdata(pdev);
-	int i;
 
 	safexcel_unregister_algorithms(priv);
-
-	for (i = 0; i < priv->config.rings; i++)
-		destroy_workqueue(priv->ring[i].workqueue);
-
+	safexcel_cleanup_rings(priv);
 	safexcel_hw_reset_rings(priv);
 }
 

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

