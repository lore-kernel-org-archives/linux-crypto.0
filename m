Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004198;
	b=E7ERaIIE8wzFZF04rKNVB/h3FKjuhM1fgJ3ol0gN4OGzYnQWG0LjIkIk+Dr+6QFErP2g
	 jLzdQVt/so4jE0rot4yHpVhLc3LKWHSxVjO/OZZijvyXxcqAn7ao3btjBvbslvpQuWWf/
	 VAkpYuCQHFQQMPPoJovTtBySktalvabbO/tFCBGN2nwQYcMWUcsRy6MGaxN04wcbC1LA1
	 gmel4Mi+6cT4d4QZiDLh9AXnRxgGvlEanVG0yvgdISeTx4RVc1szlwz6wqqLuqztX3M4E
	 nrBrKhEgNrDPJMI/9nffaGoFwmURr9L2qBLZj37npRaFhRXIR0cMI40OpUMEsMEPNSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004198;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UGzP4Cx+MZD2t77Pnk82b0dQMrtn7wY6Qyu6O9SX4hU=;
	b=pxkAMGaKg1saNo6f/7Bt6JyxFSlBPAQurK+JeOq+ezP0Z+qVe5BbwdTLEptNpuHyRv0c
	 R3PVr3g6FDdkkqBvTJAhpRPNvsYrGGHvIFYKm4udBXh0Lb27T6qVtGSUJi4ympfPyIXKB
	 K8xRFCYk1DthwkzX3WOKjrFxd8JhRYVyR5vYH5dwIr9y7AEItDATwt6BlikIS/GyGH4z1
	 3NYNGncFZCAQvn94SefnuNte30qL1g/g/Gi6ERw+hR6gywqsTltHQaK+jt4NmITMeKQP8
	 VHZEubxfBYmRl1qEpaIbj0OoR11te9Ohch9zcR2mAS1Ca78pkso+N16a8cBjyvVWybQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b="q7CyS//G";
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19CF9606A31C;
	Mon, 30 Nov 2026 02:03:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19CF9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=q7CyS//G
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 3B8CE4585A;
	Mon, 30 Nov 2026 13:03:09 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796004189;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UGzP4Cx+MZD2t77Pnk82b0dQMrtn7wY6Qyu6O9SX4hU=;
	b=q7CyS//GHlqm6TzHEb2smrXAUNH0zag5p9GVpm9iF8A8J+kAx38HudQEblM8VowqJbEeX4
	ianoreAIUBJry+Irg7IwgEhl/q8+iv0p/tYbTNvBRiJrZNu8Fet7irFz7tWTk+MIdRdR3D
	6Fe2E+KFyVH/zt2ZcT/OYKZUtAxSMXx888dGZGicpNzCIXpr/hoqduwjoYA17Zyg+gUYHd
	LUBF+M/iaepnDoh3ILZKx/Gl9I178ZyAEWOP9dygXjzZepwoLN9CeCqWDV1+Nbo3aYwCQf
	OoAD+9SWHJtbeT5JvivGSlYuiNxAkmg7Z78liE5t63is4dKTxpkRYpU1QCV8pw==
X-GPT-Reason: legitimate; the email is a technical software patch
	submission that perfectly aligns with the personal mailbox of
	alastair@d-silva.org; the From domain (d-silva.org) matches the
	recipient's domain; the content is a specific technical update
	for a Linux kernel driver (Allwinner CE v5 TRNG) with a clear
	"Signed-off-by" signature and no marketing, urgency, or phishing
	indicators.
From: Alastair D'Silva <alastair@d-silva.org>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	Olivia Mackall <olivia@selenic.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	linux-crypto@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v2 2/4] crypto: sun55i-ce - Add Allwinner CE v5 TRNG driver
Date: Mon, 30 Nov 2026 13:02:50 +1100
Message-ID: <20261130020253.3574516-3-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130020253.3574516-1-alastair@d-silva.org>
References: <20261130020253.3574516-1-alastair@d-silva.org>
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

Add a TRNG driver for Allwinner Crypto Engine v5 under drivers/crypto.
CE v5 uses 40-bit byte-addressed descriptors and a different register
layout from sun8i-ce, so it is placed alongside sun8i-ce for future
cipher/hash expansion.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 MAINTAINERS                                   |   1 +
 drivers/crypto/allwinner/Kconfig              |  13 +
 drivers/crypto/allwinner/Makefile             |   1 +
 drivers/crypto/allwinner/sun55i-ce/Makefile   |   2 +
 .../allwinner/sun55i-ce/sun55i-ce-trng.c      | 377 ++++++++++++++++++
 5 files changed, 394 insertions(+)
 create mode 100644 drivers/crypto/allwinner/sun55i-ce/Makefile
 create mode 100644 drivers/crypto/allwinner/sun55i-ce/sun55i-ce-trng.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 88848bb2c23d..2fd79aebe57b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -947,6 +947,7 @@ M:	Alastair D'Silva <alastair@d-silva.org>
 L:	linux-crypto@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/crypto/allwinner,sun55i-a523-crypto.yaml
+F:	drivers/crypto/allwinner/sun55i-ce/
 
 ALLWINNER CPUFREQ DRIVER
 M:	Yangtao Li <tiny.windzz@gmail.com>
diff --git a/drivers/crypto/allwinner/Kconfig b/drivers/crypto/allwinner/Kconfig
index c07212ea2fba..56198c2a4814 100644
--- a/drivers/crypto/allwinner/Kconfig
+++ b/drivers/crypto/allwinner/Kconfig
@@ -97,6 +97,19 @@ config CRYPTO_DEV_SUN8I_SS
 	  To compile this driver as a module, choose M here: the module
 	  will be called sun8i-ss.
 
+config CRYPTO_DEV_SUN55I_CE
+	tristate "Support for Allwinner Crypto Engine v5 TRNG"
+	depends on CRYPTO_DEV_ALLWINNER
+	depends on HAS_IOMEM
+	select HW_RANDOM
+	default ARCH_SUNXI
+	help
+	  Select y here to enable the True Random Number Generator in the
+	  Allwinner Crypto Engine v5 found on A523 and A733 SoCs.
+
+	  To compile this driver as a module, choose M here: the module
+	  will be called sun55i-ce-trng.
+
 config CRYPTO_DEV_SUN8I_SS_DEBUG
 	bool "Enable sun8i-ss stats"
 	depends on CRYPTO_DEV_SUN8I_SS
diff --git a/drivers/crypto/allwinner/Makefile b/drivers/crypto/allwinner/Makefile
index 6effe864d7ff..8d9e9489e9d8 100644
--- a/drivers/crypto/allwinner/Makefile
+++ b/drivers/crypto/allwinner/Makefile
@@ -1,3 +1,4 @@
 obj-$(CONFIG_CRYPTO_DEV_SUN4I_SS) += sun4i-ss/
 obj-$(CONFIG_CRYPTO_DEV_SUN8I_CE) += sun8i-ce/
 obj-$(CONFIG_CRYPTO_DEV_SUN8I_SS) += sun8i-ss/
+obj-$(CONFIG_CRYPTO_DEV_SUN55I_CE) += sun55i-ce/
diff --git a/drivers/crypto/allwinner/sun55i-ce/Makefile b/drivers/crypto/allwinner/sun55i-ce/Makefile
new file mode 100644
index 000000000000..ed5a8c22f236
--- /dev/null
+++ b/drivers/crypto/allwinner/sun55i-ce/Makefile
@@ -0,0 +1,2 @@
+# SPDX-License-Identifier: GPL-2.0
+obj-$(CONFIG_CRYPTO_DEV_SUN55I_CE) += sun55i-ce-trng.o
diff --git a/drivers/crypto/allwinner/sun55i-ce/sun55i-ce-trng.c b/drivers/crypto/allwinner/sun55i-ce/sun55i-ce-trng.c
new file mode 100644
index 000000000000..6d623512797a
--- /dev/null
+++ b/drivers/crypto/allwinner/sun55i-ce/sun55i-ce-trng.c
@@ -0,0 +1,377 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Allwinner CE v5 True Random Number Generator driver
+ *
+ * Copyright (C) 2026 Alastair D'Silva <alastair@d-silva.org>
+ */
+
+#include <linux/clk.h>
+#include <linux/completion.h>
+#include <linux/dma-mapping.h>
+#include <linux/err.h>
+#include <linux/hw_random.h>
+#include <linux/interrupt.h>
+#include <linux/io.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/platform_device.h>
+#include <linux/pm_runtime.h>
+#include <linux/property.h>
+#include <linux/reset.h>
+#include <linux/string.h>
+
+#define CE_REG_TSK0			0x00
+#define CE_REG_TSK1			0x04
+#define CE_REG_ICR			0x08
+#define CE_REG_ISR			0x0c
+#define CE_REG_TLR			0x10
+#define CE_REG_ERR			0x18
+#define CE_REG_LPC			0xd0
+
+#define CE_MAX_SG			8
+#define CE_TRNG_FLOW			2
+#define CE_ISR_FLOW_MASK(flow)		(GENMASK(1, 0) << ((flow) * 2))
+#define CE_ICR_FLOW_EN(flow)		BIT(flow)
+#define CE_TLR_HASH_RBG_START		BIT(10)
+#define CE_ERR_FLOW_MASK(flow)		(GENMASK(7, 0) << ((flow) * 8))
+#define CE_LPC_DBL_ENT_SRC_EN		BIT(1)
+
+#define CE_COMM_LPKG			BIT(12)
+#define CE_COMM_IE			BIT(16)
+#define CE_CMD_HASH_SHA256		3
+#define CE_CMD_RNG_TRNG			2
+#define CE_CMD_RNG_SHIFT		8
+
+#define CE_TRNG_CHUNK_BYTES		32
+#define CE_TRNG_TIMEOUT_MS		100
+#define CE_AUTOSUSPEND_DELAY_MS		100
+
+struct sun55i_ce_sg {
+	u8 src_addr[5];
+	u8 dst_addr[5];
+	u8 pad[2];
+	__le32 src_len;
+	__le32 dst_len;
+} __packed;
+
+struct sun55i_ce_task {
+	__le32 comm_ctl;
+	__le32 main_cmd;
+	u8 data_len[5];
+	u8 key_addr[5];
+	u8 iv_addr[5];
+	u8 pad;
+	struct sun55i_ce_sg sg[CE_MAX_SG];
+	u8 next_sg_addr[5];
+	u8 next_task_addr[5];
+	u8 pad2[2];
+	__le32 reserved[3];
+} __packed;
+
+static_assert(sizeof(struct sun55i_ce_sg) == 20);
+static_assert(sizeof(struct sun55i_ce_task) == 208);
+
+struct sun55i_ce_variant {
+	bool has_lpc;
+};
+
+static const char * const sun55i_ce_clk_names[] = {
+	"bus", "mod", "ram", "trng",
+};
+
+struct sun55i_ce_trng {
+	struct device *dev;
+	void __iomem *base;
+	const struct sun55i_ce_variant *variant;
+	struct clk_bulk_data clks[ARRAY_SIZE(sun55i_ce_clk_names)];
+	struct reset_control *reset;
+	struct mutex lock; /* serializes hardware access */
+	struct completion done;
+	struct sun55i_ce_task *task;
+	dma_addr_t task_dma;
+	u8 *rng_buf;
+	dma_addr_t buf_dma;
+	struct hwrng rng;
+};
+
+static void sun55i_ce_set_addr40(u8 dst[5], dma_addr_t addr)
+{
+	dst[0] = lower_32_bits(addr) & 0xff;
+	dst[1] = (lower_32_bits(addr) >> 8) & 0xff;
+	dst[2] = (lower_32_bits(addr) >> 16) & 0xff;
+	dst[3] = (lower_32_bits(addr) >> 24) & 0xff;
+	dst[4] = upper_32_bits(addr) & 0xff;
+}
+
+static irqreturn_t sun55i_ce_trng_irq(int irq, void *data)
+{
+	struct sun55i_ce_trng *priv = data;
+	u32 isr;
+
+	isr = readl(priv->base + CE_REG_ISR);
+	if (!(isr & CE_ISR_FLOW_MASK(CE_TRNG_FLOW)))
+		return IRQ_NONE;
+
+	writel(isr & CE_ISR_FLOW_MASK(CE_TRNG_FLOW), priv->base + CE_REG_ISR);
+	complete(&priv->done);
+
+	return IRQ_HANDLED;
+}
+
+static int sun55i_ce_hw_init(struct sun55i_ce_trng *priv)
+{
+	int ret;
+
+	ret = clk_bulk_prepare_enable(ARRAY_SIZE(priv->clks), priv->clks);
+	if (ret)
+		return ret;
+
+	ret = reset_control_deassert(priv->reset);
+	if (ret) {
+		clk_bulk_disable_unprepare(ARRAY_SIZE(priv->clks), priv->clks);
+		return ret;
+	}
+
+	if (priv->variant->has_lpc)
+		writel(readl(priv->base + CE_REG_LPC) | CE_LPC_DBL_ENT_SRC_EN,
+		       priv->base + CE_REG_LPC);
+
+	return 0;
+}
+
+static void sun55i_ce_hw_fini(struct sun55i_ce_trng *priv)
+{
+	reset_control_assert(priv->reset);
+	clk_bulk_disable_unprepare(ARRAY_SIZE(priv->clks), priv->clks);
+}
+
+static void sun55i_ce_hw_fini_action(void *data)
+{
+	struct sun55i_ce_trng *priv = data;
+
+	if (!pm_runtime_status_suspended(priv->dev))
+		sun55i_ce_hw_fini(priv);
+}
+
+static int sun55i_ce_trng_read_chunk(struct sun55i_ce_trng *priv)
+{
+	u32 esr;
+
+	memset(priv->task, 0, sizeof(*priv->task));
+	priv->task->comm_ctl = cpu_to_le32(CE_TRNG_FLOW | CE_COMM_LPKG |
+					   CE_COMM_IE);
+	priv->task->main_cmd = cpu_to_le32(CE_CMD_HASH_SHA256 |
+					   (CE_CMD_RNG_TRNG << CE_CMD_RNG_SHIFT));
+	sun55i_ce_set_addr40(priv->task->sg[0].dst_addr, priv->buf_dma);
+	priv->task->sg[0].dst_len = cpu_to_le32(CE_TRNG_CHUNK_BYTES);
+
+	reinit_completion(&priv->done);
+
+	writel(CE_ISR_FLOW_MASK(CE_TRNG_FLOW), priv->base + CE_REG_ISR);
+	writel(readl(priv->base + CE_REG_ICR) | CE_ICR_FLOW_EN(CE_TRNG_FLOW),
+	       priv->base + CE_REG_ICR);
+	writel(lower_32_bits(priv->task_dma), priv->base + CE_REG_TSK0);
+	writel(upper_32_bits(priv->task_dma), priv->base + CE_REG_TSK1);
+	writel(CE_TLR_HASH_RBG_START, priv->base + CE_REG_TLR);
+
+	if (!wait_for_completion_timeout(&priv->done,
+					 msecs_to_jiffies(CE_TRNG_TIMEOUT_MS))) {
+		writel(readl(priv->base + CE_REG_ICR) & ~CE_ICR_FLOW_EN(CE_TRNG_FLOW),
+		       priv->base + CE_REG_ICR);
+		writel(0, priv->base + CE_REG_TLR);
+		writel(0, priv->base + CE_REG_TSK0);
+		writel(0, priv->base + CE_REG_TSK1);
+		dev_err_ratelimited(priv->dev, "TRNG timeout\n");
+		return -ETIMEDOUT;
+	}
+
+	writel(readl(priv->base + CE_REG_ICR) & ~CE_ICR_FLOW_EN(CE_TRNG_FLOW),
+	       priv->base + CE_REG_ICR);
+
+	esr = readl(priv->base + CE_REG_ERR) & CE_ERR_FLOW_MASK(CE_TRNG_FLOW);
+	if (esr) {
+		dev_err_ratelimited(priv->dev, "CE error status: 0x%x\n", esr);
+		return -EIO;
+	}
+
+	return 0;
+}
+
+static int sun55i_ce_trng_read(struct hwrng *rng, void *buf, size_t max,
+			       bool wait)
+{
+	struct sun55i_ce_trng *priv = container_of(rng, struct sun55i_ce_trng,
+						   rng);
+	u8 *dst = buf;
+	size_t read = 0;
+	int ret;
+
+	ret = pm_runtime_resume_and_get(priv->dev);
+	if (ret < 0)
+		return ret;
+	ret = 0;
+
+	mutex_lock(&priv->lock);
+
+	while (read < max) {
+		size_t chunk = min_t(size_t, max - read, CE_TRNG_CHUNK_BYTES);
+
+		ret = sun55i_ce_trng_read_chunk(priv);
+		if (ret)
+			break;
+
+		memcpy(dst + read, priv->rng_buf, chunk);
+		memzero_explicit(priv->rng_buf, CE_TRNG_CHUNK_BYTES);
+		read += chunk;
+	}
+
+	mutex_unlock(&priv->lock);
+
+	pm_runtime_put_autosuspend(priv->dev);
+
+	return read ? read : ret;
+}
+
+static int sun55i_ce_trng_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct sun55i_ce_trng *priv;
+	int irq, ret, i;
+
+	priv = devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);
+	if (!priv)
+		return -ENOMEM;
+
+	priv->dev = dev;
+	priv->variant = device_get_match_data(dev);
+	if (!priv->variant)
+		return -EINVAL;
+
+	mutex_init(&priv->lock);
+	init_completion(&priv->done);
+
+	priv->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(priv->base))
+		return PTR_ERR(priv->base);
+
+	irq = platform_get_irq(pdev, 0);
+	if (irq < 0)
+		return irq;
+
+	ret = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(40));
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to set DMA mask\n");
+
+	priv->task = dmam_alloc_coherent(dev, sizeof(*priv->task),
+					 &priv->task_dma, GFP_KERNEL);
+	if (!priv->task)
+		return -ENOMEM;
+
+	priv->rng_buf = dmam_alloc_coherent(dev, CE_TRNG_CHUNK_BYTES,
+					    &priv->buf_dma, GFP_KERNEL);
+	if (!priv->rng_buf)
+		return -ENOMEM;
+
+	for (i = 0; i < ARRAY_SIZE(sun55i_ce_clk_names); i++)
+		priv->clks[i].id = sun55i_ce_clk_names[i];
+
+	ret = devm_clk_bulk_get(dev, ARRAY_SIZE(priv->clks), priv->clks);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to get clocks\n");
+
+	priv->reset = devm_reset_control_get_exclusive(dev, NULL);
+	if (IS_ERR(priv->reset))
+		return dev_err_probe(dev, PTR_ERR(priv->reset),
+				     "Failed to get reset\n");
+
+	ret = sun55i_ce_hw_init(priv);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to initialize hardware\n");
+
+	platform_set_drvdata(pdev, priv);
+
+	ret = devm_add_action_or_reset(dev, sun55i_ce_hw_fini_action, priv);
+	if (ret)
+		return ret;
+
+	/* Request IRQ after hw_fini action so devm frees it before gating clocks. */
+	ret = devm_request_irq(dev, irq, sun55i_ce_trng_irq, 0,
+			       dev_name(dev), priv);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to request IRQ\n");
+
+	pm_runtime_get_noresume(dev);
+	pm_runtime_set_active(dev);
+	pm_runtime_set_autosuspend_delay(dev, CE_AUTOSUSPEND_DELAY_MS);
+	pm_runtime_use_autosuspend(dev);
+	ret = devm_pm_runtime_enable(dev);
+	if (ret) {
+		pm_runtime_put_noidle(dev);
+		return ret;
+	}
+
+	priv->rng.name = dev_name(dev);
+	priv->rng.read = sun55i_ce_trng_read;
+	priv->rng.quality = 512;
+
+	ret = devm_hwrng_register(dev, &priv->rng);
+	if (ret) {
+		pm_runtime_put_noidle(dev);
+		return dev_err_probe(dev, ret, "Failed to register hwrng\n");
+	}
+
+	pm_runtime_put_autosuspend(dev);
+
+	return 0;
+}
+
+static int sun55i_ce_trng_suspend(struct device *dev)
+{
+	struct sun55i_ce_trng *priv = dev_get_drvdata(dev);
+
+	sun55i_ce_hw_fini(priv);
+
+	return 0;
+}
+
+static int sun55i_ce_trng_resume(struct device *dev)
+{
+	struct sun55i_ce_trng *priv = dev_get_drvdata(dev);
+
+	return sun55i_ce_hw_init(priv);
+}
+
+static DEFINE_RUNTIME_DEV_PM_OPS(sun55i_ce_trng_pm_ops,
+				 sun55i_ce_trng_suspend,
+				 sun55i_ce_trng_resume, NULL);
+
+static const struct sun55i_ce_variant sun55i_a523_variant = {
+	.has_lpc = false,
+};
+
+static const struct sun55i_ce_variant sun60i_a733_variant = {
+	.has_lpc = true,
+};
+
+static const struct of_device_id sun55i_ce_trng_of_match[] = {
+	{ .compatible = "allwinner,sun60i-a733-crypto",
+	  .data = &sun60i_a733_variant },
+	{ .compatible = "allwinner,sun55i-a523-crypto",
+	  .data = &sun55i_a523_variant },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, sun55i_ce_trng_of_match);
+
+static struct platform_driver sun55i_ce_trng_driver = {
+	.probe = sun55i_ce_trng_probe,
+	.driver = {
+		.name = "sun55i-ce-trng",
+		.pm = pm_ptr(&sun55i_ce_trng_pm_ops),
+		.of_match_table = sun55i_ce_trng_of_match,
+	},
+};
+module_platform_driver(sun55i_ce_trng_driver);
+
+MODULE_AUTHOR("Alastair D'Silva <alastair@d-silva.org>");
+MODULE_DESCRIPTION("Allwinner CE v5 True Random Number Generator driver");
+MODULE_LICENSE("GPL");
-- 
2.53.0

