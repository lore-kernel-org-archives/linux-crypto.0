Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843944;
	b=zWOZQ0vfULLX3UxO7OqF4Imn2u5yrIsCK1GbGxo9w1GMPIB1I18bOCdb+VjdthGWT3Ga
	 BJuLXsPRZ0iWmmvf7hZOVxto7TRbS7a3xuUCi3eATOMpe84h8WwXWiRppDV6oR+LM32zS
	 BzK7dbSdKhQb4WYK0AzX6GTgCcuKamtT6w7CEga1avBplmrLJv8xRqrgKpXYXS9+XFiT3
	 /Mq0iJ97UoiX3HkDkakNNeaTR3ggirKOVJeDXtcmHVQPldcY8z7EVKl8y7aD5QKy3pomf
	 hvowD5lAlkteaHdHY1ZPy7Pvf2+cyzXfD8N1DrYRR08HffxbgUtdu2ZYM/jWZxeDM8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=E3eM1CGImF8lGxiPKUe2jSESam8EmVi+2OiPpG3jeoc=;
	b=Piz5pQ3G9Js7YAisntGgzVmQm8q5it4NUWmmL1Mf/4UvvJIFnOV9UxzilcE738SOgtmq
	 R3ANxFhRtdTz2mxJfs7o+U2ia0sO7j1MAFLhsnNOZ/e1LL4JlMMJVFrTb1IBrPWIZ8fUQ
	 v47Lfgo+1jnsh8eHzzAIro0kiECwXRSWaDNYhU4boxhi58NLFfcg9LwlSLAaFidhI2LEB
	 Zr99zoULQe9yDrvr9KpfxMeEkzMZgln0zPBQbxw8OTvcwF7piXqSxmglImwC5hFrcf/8X
	 5PJywyLgN8TVzigk3dWqEAO15oGxpSRtEAmetvTL2OUmBOiLt3GWCqEgDA9Ry4FaNjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0nycJjpy;
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15CDB606A68C
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 19:19:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15CDB606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0nycJjpy
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c39dfe8f97so908596e87.0
        for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 11:19:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843941; x=1797448741; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E3eM1CGImF8lGxiPKUe2jSESam8EmVi+2OiPpG3jeoc=;
        b=0nycJjpyGvUZVSgB1TDK5YB21aEXERRoHQzSB3BSQjOn+Dt5unZ+qsITI8kZLf+czk
         jZaCGUBzqAJsWJTZcvXjgwUgpNcis8yeTAKnVm9/aEv23xRFsN3o+hC/DzBB42hTi1RU
         LHtgI8Q7AepcGA6yM1LGCPfSZpOJl7H5/llolNXdndhPexnG3dhlzUkWK9EfxmnI2Wg8
         tP0FyVyxH6Z+TaXObb7wISNXtocdLznMhmIpIWKFXcfugxf4l03dJNN2u8+EqPFqfgts
         9ZMzkXY8TUfGxz0Bbo6GSKqZdiCWvrGUfnaXoN7s0xWI0Qxr1u2WFfx6KDLCXJFOs7iJ
         T1uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843941; x=1797448741;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E3eM1CGImF8lGxiPKUe2jSESam8EmVi+2OiPpG3jeoc=;
        b=AVpjIqz0Xwq/7K5BJi11LhszRj7xjQ08/vYd6uqT6WN77uD0X3L11N9rHpbIrT5NGb
         VgHvXmFUzH41LxkUgLsiYtqFfqycu50G6jz63bvyTwWKjfk9sFo/1Xt2ABGJES7/iNcD
         thbcybzSz2ggCPr1HvMDbpy72WtpgI1vqshyvDQiPqXT5H6ndcBMwC63+KLtahs054Tq
         /A9ZBmgyS7g3X0/h1A1AhlOEvDhuhzlWxy/2oje6ciL4r0tztrdKxZDJT7Oex595cPsW
         aR2iEctutf/VQzIrar+tveFQLU6YpYhJxJhpjECLMpXBui9jl9c1aeVHwht1VaaQbCmk
         VZVw==
X-Forwarded-Encrypted: i=1; AL+hErE5eetmsEtj+p37rcVCjq5NwYA+6H+CIJw2agJBsDa260sL0kFiMoVg8Hy5WY7R/vfJ1szH2/KUKoiYKyw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGud/2i0oKv946XG/XwTP6/atV9jYeHi3qL+vWEDwmGi2IaHyPN
	Ai5ch1YjurUya7oRG4f1yfBqmCS1XjHVw/+1krx516xinWW9pCvtP5s5
X-Gm-Gg: AZFdTZcOt/SRRDhmxfRkDtw2xFt8NxZNJkHNgJZ+z5vf8qE6VTGI4n0AP5j/dQN2dXQ
	8M/oVxBJXu8aflb9YSiR9D5z4eCLhXPCl+oN7ORa3YemlI9B/lIbiKK7r3Z3wBuzbCyzn3h0Tps
	BncFCzCiELn7RhwrnXNYnB0ZFJiUQXu0+VjB53QtMowOOfj4BJfCDM6Qk7MHE52RFOZccc/0Q80
	cHfAlo22xw6bp7DLHhwViFqt1o3OmS+og5VZ7f3PwJqNT8rQO/kUiMs9qmzn7sA6qAPIRuViUUZ
	9EmuzNQoqe6XnkJZ8gIKSk/8BGw59zCSWMe/QYEfwDgx8tj4FM8e/t9mJpyFBIYI5LP8Wht+e96
	FxtYWV+GxdDClACm0eMswF5Ap7abUiilQw+R8+pjqZ1CD50c/kMi5xh/5373KUiURcPRYf127Ek
	HgI2x8YV454HuoNpk48RcvhRYnOCLpXMbU0PWfo84a4RXRlV3g+1HGb/wFPz1oQZsz93dDOvvrg
	fGImG95S9hGGo0E+PNayKQ1tLsRwhUMXNZIESdwrXIfx45Y+07pQmvDF/lM+yh8np3tid0XQwiX
	EkX2NYExIntugeCFVUT4gHLea8CnmAZNSUCDy/MdgLkJN9sc8oWt7KQgcsnP+vHWr1gBBSbEIJ4
	DwA==
X-Received: by 2002:a05:6512:3e07:b0:5c3:a9b6:bbde with SMTP id 2adb3069b0e04-5c3b4ba7bdfmr958149e87.13.1796843941273;
        Wed, 09 Dec 2026 11:19:01 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b462bfd1sm717676e87.81.2026.12.09.11.18.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:19:01 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Olivia Mackall <olivia@selenic.com>,
 Herbert Xu <herbert@gondor.apana.org.au>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 linux-crypto@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 22:16:11 +0300
Subject: [PATCH v3 2/3] hwrng: Add Cortina Systems CS7542 TRNG driver
Message-ID: <20261209-cs75xx-trng-v3-2-e53888ee6ed0@gmail.com>
In-Reply-To: <20261209-cs75xx-trng-v3-0-e53888ee6ed0@gmail.com>
References: <20261209-cs75xx-trng-v3-0-e53888ee6ed0@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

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
 drivers/char/hw_random/cs75xx-trng.c | 188 +++++++++++++++++++++++++++
 3 files changed, 200 insertions(+)
 create mode 100644 drivers/char/hw_random/cs75xx-trng.c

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
index 000000000000..0e0bf53b6650
--- /dev/null
+++ b/drivers/char/hw_random/cs75xx-trng.c
@@ -0,0 +1,188 @@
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
+				 val & TRNG_IRQ_DONE, 1, TRNG_TIMEOUT_US);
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
+	writel(0, t->base + TRNG_IRQ_EN);
+	writel(TRNG_IRQ_DONE, t->base + TRNG_IRQ_STAT);
+	t->pending = false;
+	writel(TRNG_CTRL_RESEED, t->base + TRNG_CTRL);
+	return cs75xx_trng_wait(t);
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
+MODULE_DESCRIPTION("Cortina CS75xx TRNG driver");
+MODULE_LICENSE("GPL");
