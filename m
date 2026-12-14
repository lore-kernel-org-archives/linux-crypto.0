Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797224769;
	b=WNivZ1G7NZ9XDRmnF/2Pqcr5DUrj97k5BDM6LpXhbigNm7RNG6zqkHHoadzXKn+KdvOR
	 b/1gWYWyhtzr3/rnMMo1J/OnT0BGlGajH/xeZcI7wZbjTZoWjxa6VsTdlzrIqGwHnsq8F
	 JmpYDdl2YkgzgVm0n21iL9ev+CLwFe/UFuCzaX88OGvxBFAAlSSRGweZtpl31Go+HXRh8
	 vD4Z1f573EtB3iIbS6Ps0ytvfTtokgq33mGhEDk/lYONSE6Q48Er8BTsuGwRzjvk61lmy
	 GtNcvygd+bf9lA7oh+unyXI9Nc6Apq+22TGE4iufhbe1DwCf1W5k5Em2ZpG6/CB6Tjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797224769;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QRyJ8A7fL1PlzFN1CiYHLVqaP3TyUEsUAcYNMFwA1KI=;
	b=I2kqBoXgeIOOwdWGIblc2absvAPcA7Jzxm0Hw8rcTA+92d87//GUM8UG7+gRqKo4SnIc
	 KVxVquTVM0gYoaU7r/LFz40ShVy+v7oe/t+/MJHJH+xmN65aEIzbk+gmCHlQNMy24DOIR
	 PiRzg//HbW1doYHiSwsKKJq9u2GKYVX2QSQiPN3AAEOiSm3Cws3n67VCgbo/zZ2EAky1G
	 HFEMIwxA7PDqKSZ0D1K1G0h3/rnsiiCBfsBRoQfSd3Rv1NZ9hJ/PSEuYBzjzLElRTH6Pj
	 x1qL4Z7h4t1cLy/wKMOoApTz9Z/WKOfaGZzQQRDzKMGLe71RcihjQk9d+x8wvvxJdAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oiTqMLl4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55F0260A3812;
	Mon, 14 Dec 2026 05:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oiTqMLl4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797224768;
	b=Y2cvw8KSo9NJf+eaaQIkmgu/5YBCO3G6N3cb8tqNwCPaUsvieMlQI04LVG2xQvqhXihQ
	 DAgjcBSJY4hr9PAgHFWHD3ZDkxfsEOl8Mo8BAzLnmM40hVOTJ2gMCjHM8Nnese8BNr1TA
	 mZWB0sowqO9zyc/UFmMuSDgXVF+OaPVTmmWzKu2/63gVzV9e+oCdNSkIkVhlLeFaDhpm1
	 G3S6tG4Ot6vje802Eyvgo9g2RjHEpJrwZ3J5CCumSyuEooRfrtIoGJ+rK5+Qdme/qcn/2
	 NhnoNgNpxr2MaYy7N+xaEt5ihkN5ijY/UFx8TqlW8N6SEyISdoYquysMFuqj7SPKD4w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797224768;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QRyJ8A7fL1PlzFN1CiYHLVqaP3TyUEsUAcYNMFwA1KI=;
	b=a7xMngpDoz+JSQekaxdUmKQF3X6/HRY/TvPZeWojEpgvLtinDWitPViNOC0gUkkjTI/Q
	 29g6y6USnnwdqAsUKXTNtWlwSJ59PctDXv6ZTp1kFsx+NirwUlUZt1i/UqBAxmzWhFcOp
	 gWpAHkmYIVl0wbdovci01wm31o8ziQb5KPtZljsaQgh6uOPNqXKS1OJ7SWEr/JM5idE0a
	 QP4+woJwSSPSuLiavZ1xAwRz6mSWWqvQxtgGvUaQ+0BbybAmlub6gMneIzhbCJFuieblw
	 jKGZLUT9OY0AujiP4c8a36b4pns4NoZyfuUk1qQHa4mtgdoUnYnyIL4SSr6snfc5j+g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 003841F01D7E;
	Mon, 14 Dec 2026 05:06:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797224768;
	bh=QRyJ8A7fL1PlzFN1CiYHLVqaP3TyUEsUAcYNMFwA1KI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oiTqMLl4Je79Sksb5zWjBkLAm+LeRnO2jGL1GNBYEhDZq5awwMTr8jgxCEfyIVwtI
	 gGEsCNYYfF401C5UyuFrM6Po+yVg+eCER1QdhhjO84+0fVl2t4X9TfB5EU1DIg+Ja+
	 7pd6H0My8oIf2kPm4LtdGf/ILgp8WZE1mG6Y73cdBekGcesVXfQlY6hv2pbvMCGqcJ
	 jfzRfEiRfWvoDLpt8hew8E0/p/5hNntlfk0Wfl0NduigXezMMCL8Psw3rUlwolWaCN
	 wuKjE+V9u9lUAXR5q6b2gEwrDTmOzAsHk+vfwZL5bVAlysCcjMhvSDswO33LpMyKXj
	 g0zIm1vY9ujmg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7A58B53958;
	Mon, 14 Dec 2026 05:06:05 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 08:06:05 +0300
Subject: [PATCH v4 2/3] hwrng: Add Cortina Systems CS7542 TRNG driver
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
Message-Id: <20261214-b4-cs7542-trng-v4-2-c713bc231b9d@gmail.com>
References: <20261214-b4-cs7542-trng-v4-0-c713bc231b9d@gmail.com>
In-Reply-To: <20261214-b4-cs7542-trng-v4-0-c713bc231b9d@gmail.com>
To: Olivia Mackall <olivia@selenic.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 linux-crypto@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797224764; l=7917;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=WS/iuylYNJjKI3JpqyYQqck9EHqNFY363Fe0ScQOTZY=;
 b=XR2JSqH+JeCbLA+CBD6+PPn9C2TEeZnHrxTDBNruxLYX+B33yDjida7rk0CEBUVHFHQw8NRv3
 ksgK8Uj7eLADMVjp2cIoM1OLtgyzGz7H17LU/60LSICbJtswJIIVyIb
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Adapt the OpenWrt implementation to use a syscon regmap for the shared
scratch bit. Bound polling and retain a pending request across
nonblocking calls instead of entering a blocking poll when wait=false.
Handle partial output and wipe the temporary data on error paths.

Retain the existing OpenWrt entropy quality setting of 512 for review.
Hardware output smoke tests do not establish an entropy estimate.

Restrict hardware reseeding to the documented CS7542 A1 revision, using
identification bits read through the global syscon before registration.
The vendor driver avoids ring reseeding on A0 for erratum 28891; its
RTC/timer-derived nonce workaround is not a replacement entropy source.
Propagate identification errors and reject unsupported revisions.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 drivers/char/hw_random/Kconfig       |  11 ++
 drivers/char/hw_random/Makefile      |   1 +
 drivers/char/hw_random/cs75xx-trng.c | 200 +++++++++++++++++++++++++++++++++++
 3 files changed, 212 insertions(+)

diff --git a/drivers/char/hw_random/Kconfig b/drivers/char/hw_random/Kconfig
index d3108991c251..1c6a3f9f89cb 100644
--- a/drivers/char/hw_random/Kconfig
+++ b/drivers/char/hw_random/Kconfig
@@ -648,6 +648,17 @@ config HW_RANDOM_QCOM
 	  To compile this driver as a module, choose M here. The
 	  module will be called qcom-rng. If unsure, say N.
 
+
+config HW_RANDOM_CS75XX
+	tristate "Cortina Systems CS7542 random number generator"
+	depends on OF && HAS_IOMEM
+	select MFD_SYSCON
+	help
+	  Support the Elliptic random number generator in the CS7542 SoC.
+	  Access the shared global control block through a syscon regmap.
+	  Provide polled reads through the hardware RNG framework.
+	  The module will be named cs75xx-trng.
+
 endif # HW_RANDOM
 
 config UML_RANDOM
diff --git a/drivers/char/hw_random/Makefile b/drivers/char/hw_random/Makefile
index 8fce2aa6cf7d..b7b5fdaa72f0 100644
--- a/drivers/char/hw_random/Makefile
+++ b/drivers/char/hw_random/Makefile
@@ -55,3 +55,4 @@ obj-$(CONFIG_HW_RANDOM_ROCKCHIP) += rockchip-rng.o
 obj-$(CONFIG_HW_RANDOM_JH7110) += jh7110-trng.o
 obj-$(CONFIG_HW_RANDOM_XILINX) += xilinx-trng.o
 obj-$(CONFIG_HW_RANDOM_QCOM) += qcom-rng.o
+obj-$(CONFIG_HW_RANDOM_CS75XX)		+= cs75xx-trng.o
diff --git a/drivers/char/hw_random/cs75xx-trng.c b/drivers/char/hw_random/cs75xx-trng.c
new file mode 100644
index 000000000000..f8b175c2685e
--- /dev/null
+++ b/drivers/char/hw_random/cs75xx-trng.c
@@ -0,0 +1,200 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Cortina CS75xx (Goldengate) true random number generator
+ *
+ * The block is an Elliptic TRNG: control at 0x00, interrupt status at 0x04,
+ * interrupt enable at 0x08 and four data words from 0x10. A new value is
+ * requested with GEN_NEW and is ready when the DONE status bit is set.
+ * The vendor driver also sets bit 5 of the GLOBAL_SCRATCH register before
+ * using the block, so does this one.
+ */
+
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+#include <linux/hw_random.h>
+#include <linux/io.h>
+#include <linux/iopoll.h>
+#include <linux/mfd/syscon.h>
+#include <linux/of.h>
+#include <linux/regmap.h>
+#include <linux/slab.h>
+#include <linux/string.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+
+#define TRNG_CTRL		0x00
+#define TRNG_CTRL_GEN_NEW	BIT(0)
+#define TRNG_CTRL_RESEED	BIT(31)
+#define TRNG_IRQ_STAT		0x04
+#define TRNG_IRQ_EN		0x08
+#define TRNG_IRQ_DONE		BIT(27)
+#define TRNG_DATA		0x10
+#define TRNG_WORDS		4
+
+#define GLOBAL_JTAG_ID		0x00
+#define GLOBAL_JTAG_ID_SOC	GENMASK(15, 12)
+#define GLOBAL_JTAG_ID_CS7542_A1	8
+
+#define GLOBAL_SCRATCH		0xc0
+#define GLOBAL_SCRATCH_TRNG	BIT(5)
+
+#define TRNG_POLL_US		10
+#define TRNG_TIMEOUT_US		10000
+
+struct cs75xx_trng {
+	struct hwrng rng;
+	void __iomem *base;
+	struct regmap *global;
+	bool pending;
+};
+
+static int cs75xx_trng_wait(struct cs75xx_trng *t)
+{
+	u32 val;
+	int ret;
+
+	ret = readl_poll_timeout(t->base + TRNG_IRQ_STAT, val,
+				 val & TRNG_IRQ_DONE, TRNG_POLL_US, TRNG_TIMEOUT_US);
+	if (!ret)
+		writel(TRNG_IRQ_DONE, t->base + TRNG_IRQ_STAT);
+	return ret;
+}
+
+static int cs75xx_trng_init(struct hwrng *rng)
+{
+	struct cs75xx_trng *t = container_of(rng, struct cs75xx_trng, rng);
+	int ret;
+
+	ret = regmap_update_bits(t->global, GLOBAL_SCRATCH,
+				 GLOBAL_SCRATCH_TRNG, GLOBAL_SCRATCH_TRNG);
+	if (ret)
+		return ret;
+	/* Reselection can follow a read or a reseed which is still busy. */
+	if (t->pending) {
+		ret = cs75xx_trng_wait(t);
+		if (ret)
+			return ret;
+	}
+
+	writel(0, t->base + TRNG_IRQ_EN);
+	writel(TRNG_IRQ_DONE, t->base + TRNG_IRQ_STAT);
+	t->pending = true;
+	writel(TRNG_CTRL_RESEED, t->base + TRNG_CTRL);
+	ret = cs75xx_trng_wait(t);
+	if (!ret)
+		t->pending = false;
+	return ret;
+}
+
+static int cs75xx_trng_read(struct hwrng *rng, void *buf, size_t max, bool wait)
+{
+	struct cs75xx_trng *t = container_of(rng, struct cs75xx_trng, rng);
+	u32 data[TRNG_WORDS];
+	size_t done = 0;
+	int i, ret;
+
+	while (done < max) {
+		size_t n = min(max - done, sizeof(data));
+
+		if (!t->pending) {
+			writel(TRNG_IRQ_DONE, t->base + TRNG_IRQ_STAT);
+			writel(TRNG_CTRL_GEN_NEW, t->base + TRNG_CTRL);
+			t->pending = true;
+		}
+
+		if (wait) {
+			ret = cs75xx_trng_wait(t);
+		} else {
+			if (!(readl(t->base + TRNG_IRQ_STAT) & TRNG_IRQ_DONE))
+				break;
+			writel(TRNG_IRQ_DONE, t->base + TRNG_IRQ_STAT);
+			ret = 0;
+		}
+		if (ret) {
+			memzero_explicit(data, sizeof(data));
+			return done ? done : ret;
+		}
+
+		t->pending = false;
+		for (i = 0; i < TRNG_WORDS; i++)
+			data[i] = readl(t->base + TRNG_DATA + 4 * i);
+		memcpy((u8 *)buf + done, data, n);
+		done += n;
+
+		if (!wait)
+			break;
+	}
+
+	memzero_explicit(data, sizeof(data));
+	return done;
+}
+
+/* A0 ring reseeding is affected by vendor erratum 28891. Do not replace
+ * the entropy source with the vendor's RTC/timer-derived nonce workaround.
+ */
+static int cs75xx_trng_check_revision(struct device *dev, struct regmap *global)
+{
+	u32 id;
+	int ret;
+
+	ret = regmap_read(global, GLOBAL_JTAG_ID, &id);
+	if (ret)
+		return dev_err_probe(dev, ret, "cannot read SoC revision\n");
+
+	if (FIELD_GET(GLOBAL_JTAG_ID_SOC, id) != GLOBAL_JTAG_ID_CS7542_A1)
+		return dev_err_probe(dev, -ENODEV,
+				     "hardware reseeding requires CS7542 A1\n");
+
+	return 0;
+}
+
+static int cs75xx_trng_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct cs75xx_trng *t;
+	int ret;
+
+	t = devm_kzalloc(dev, sizeof(*t), GFP_KERNEL);
+	if (!t)
+		return -ENOMEM;
+
+	t->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(t->base))
+		return PTR_ERR(t->base);
+
+	t->global = syscon_regmap_lookup_by_phandle(dev->of_node,
+						    "cortina,syscon");
+	if (IS_ERR(t->global))
+		return dev_err_probe(dev, PTR_ERR(t->global),
+				     "cannot get global control regmap\n");
+
+	ret = cs75xx_trng_check_revision(dev, t->global);
+	if (ret)
+		return ret;
+
+	t->rng.name = dev_name(dev);
+	t->rng.init = cs75xx_trng_init;
+	t->rng.read = cs75xx_trng_read;
+	t->rng.quality = 512;
+
+	return devm_hwrng_register(dev, &t->rng);
+}
+
+static const struct of_device_id cs75xx_trng_of_match[] = {
+	{ .compatible = "cortina,cs7542-trng" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, cs75xx_trng_of_match);
+
+static struct platform_driver cs75xx_trng_driver = {
+	.probe = cs75xx_trng_probe,
+	.driver = {
+		.name = "cs75xx-trng",
+		.of_match_table = cs75xx_trng_of_match,
+	},
+};
+module_platform_driver(cs75xx_trng_driver);
+
+MODULE_AUTHOR("Fil Dunsky <filipp.dunsky@gmail.com>");
+MODULE_DESCRIPTION("Cortina CS75xx TRNG driver");
+MODULE_LICENSE("GPL");

-- 
2.53.0


