Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974686;
	b=k/TSGM5LFaS5Gy6scIHUqiV1dPLXW9dDzWWXoXQmSvTytI6LPlKRbQJzX8kiLie0Aey5
	 53KR4JF5GZJjhqGhMyWTaTZwn2UJIrxmtrME1wivUv/xymaSJ1LAnsxEctNiQ4TT9Tul6
	 EZaLyIB7uVlPgIPFgkdOO2ApvsKiBXr+H0jj6AXwM/rYROea194FzdEHLb4sL+mWYa9R7
	 WLSV6Ww/6gtuBbR0y6vzCjOWY6WyMJWS9nCDLPhkhFUi+u3s4cUso3BJDIF5VDLj0SspR
	 r9aoVQSc0P5AvBMgHYOsTInvMuBVK1Yn7TkzhQtkXm0WooBaiNyPhH2R4gOwXhggigQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974686;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=kWGLc47vYut7FuyStFDLOXBSLG5hZ7HPHg4o7eCPPbs=;
	b=XtDLmLENeOsBlqmwwY2w6eXS0tSGbgfneA3R3ZgUjzX0nPamWkGk845w0negMJbi8Dm+
	 jjP4WIFl07IGWDUDFRccFQ4qsejUwFYQJA6t/yqlZ3YdJ94TkFcW2Pjh77peOYChrry98
	 el3QY23MH5xQmEc301zWeka+QXTgripAPOYS3Q8ACajhsbsk/KDkvT6dt7CWpGkv2ahyK
	 xEdXPxgZPAUXzkbRI+7Ev7m3mQOQyW6s2VcEEbRGyHiygAXs94d6VbPYw/NZrXyi7HRVC
	 sWrIDbOJl3wHIO0REIV1D8ITsKIFZ3PVwQwYrKgMp4yqAXYWlLeuwqRmgTw/aHDgqQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 66B56606A31D;
	Fri, 11 Dec 2026 07:38:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66B56606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=kWGLc47vYu
	t7FuyStFDLOXBSLG5hZ7HPHg4o7eCPPbs=; b=cz/nJ+wpZmmmhEu8zGVBUJ4VjQ
	gedG5rFsm6hUFgJZmVoB13+SQv3SNmgomuI4aysRhkExeZhCkQNdq4sN7LVRzaHs
	JmL+AZgcZ19CAtC9YGUnKJCd7301kPIsBbrP0xM4wZ1qpFPn5pAKerZP99bgELxk
	FQV4ZadxhEgCPSip0=
Received: from q.localdomain (unknown [113.200.174.35])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkBWepA8qBtr4uQjAA--.25218S2;
	Fri, 11 Dec 2026 15:37:48 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: Tom Lendacky <thomas.lendacky@amd.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: [PATCH v2] crypto: ccp - Reject MMIO resources that do not cover CCP registers
Date: Fri, 11 Dec 2026 15:37:31 +0800
Message-Id: <20261211073731.28593-1-23159100078@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:BbQMCkBWepA8qBtr4uQjAA--.25218S2
X-Coremail-Antispam: 1UD129KBjvJXoWxKry5Kr4DXrW5Kw13XF4UXFb_yoWxJr4DpF
	WkAaySyry8Kr4DGws7Aw1Uua4rW3sa934SkrWUJ34av3Z3XFW8trW3CFW7CFnFyFykAry3
	tFWYyFW7ua1kZaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvGb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r
	18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lc7CjxVAaw2AFwI0_JF0_Jw1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr
	0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY
	17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcV
	C0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY
	6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa
	73UjIFyTuYvjxUcmiiUUUUU
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAgUECWsavV9xSAAAsg

The devres conversion removed the MMIO length checks from both the PCI
and platform probes. A mapping can succeed even when the resource does
not cover all registers accessed by the driver. PCI CCPv3 starts its
register window at offset 0x20000, so a short BAR can put even the
initial queue mask read outside the mapping. The platform variant uses
offset zero but still needs space for the queue registers.

Record the required register span in each CCP version descriptor,
including the last queue or configuration register and its access width.
Check the PCI BAR and the platform memory resource against the span at
the version's register offset before mapping. Return -ENODEV when the
resource is too short.

Fixes: 970e8303cb8d ("crypto: ccp - Use devres interface to allocate PCI/iomap and cleanup")
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
Changes in v2:
- Validate the platform MMIO resource before mapping it, using the same
  version-specific register span as the PCI path (Sashiko review).
- Update the subject and commit message to cover both probe paths.

v1: https://lore.kernel.org/linux-crypto/20261211030519.22853-1-23159100078@stu.xidian.edu.cn/

 drivers/crypto/ccp/ccp-dev-v3.c  |  4 ++++
 drivers/crypto/ccp/ccp-dev-v5.c  |  3 +++
 drivers/crypto/ccp/sp-dev.h      |  1 +
 drivers/crypto/ccp/sp-pci.c      | 14 ++++++++++++++
 drivers/crypto/ccp/sp-platform.c | 14 +++++++++++++-
 5 files changed, 35 insertions(+), 1 deletion(-)

diff --git a/drivers/crypto/ccp/ccp-dev-v3.c b/drivers/crypto/ccp/ccp-dev-v3.c
index 60a133e23e5f5c0597ed8430caec6f760881351d..3fb8c067f33ecbd47e63833e4e3b0d05eb63e7c6 100644
--- a/drivers/crypto/ccp/ccp-dev-v3.c
+++ b/drivers/crypto/ccp/ccp-dev-v3.c
@@ -585,6 +585,8 @@ const struct ccp_vdata ccpv3_platform = {
 	.setup = NULL,
 	.perform = &ccp3_actions,
 	.offset = 0,
+	.io_regs_size = CMD_Q_CACHE_BASE +
+			CMD_Q_CACHE_INC * (MAX_HW_QUEUES - 1) + sizeof(u32),
 	.rsamax = CCP_RSA_MAX_WIDTH,
 };
 
@@ -593,5 +595,7 @@ const struct ccp_vdata ccpv3 = {
 	.setup = NULL,
 	.perform = &ccp3_actions,
 	.offset = 0x20000,
+	.io_regs_size = CMD_Q_CACHE_BASE +
+			CMD_Q_CACHE_INC * (MAX_HW_QUEUES - 1) + sizeof(u32),
 	.rsamax = CCP_RSA_MAX_WIDTH,
 };
diff --git a/drivers/crypto/ccp/ccp-dev-v5.c b/drivers/crypto/ccp/ccp-dev-v5.c
index dcd6aab51e4767fca9e36c80d26155303ec1b722..e155d3e5a093d7dfbeca2d476319620b37a5d11f 100644
--- a/drivers/crypto/ccp/ccp-dev-v5.c
+++ b/drivers/crypto/ccp/ccp-dev-v5.c
@@ -1115,6 +1115,8 @@ const struct ccp_vdata ccpv5a = {
 	.setup = ccp5_config,
 	.perform = &ccp5_actions,
 	.offset = 0x0,
+	.io_regs_size = CMD5_Q_STATUS_INCR * MAX_HW_QUEUES +
+			CMD5_Q_AX_CACHE_BASE + sizeof(u32),
 	.rsamax = CCP5_RSA_MAX_WIDTH,
 };
 
@@ -1124,5 +1126,6 @@ const struct ccp_vdata ccpv5b = {
 	.setup = ccp5other_config,
 	.perform = &ccp5_actions,
 	.offset = 0x0,
+	.io_regs_size = CMD5_CLK_GATE_CTL_OFFSET + sizeof(u32),
 	.rsamax = CCP5_RSA_MAX_WIDTH,
 };
diff --git a/drivers/crypto/ccp/sp-dev.h b/drivers/crypto/ccp/sp-dev.h
index a83751cfd00603c609ce037d83bbad39d7e87387..4bf7d6281a43d6aaf3933445ac85011a454ac783 100644
--- a/drivers/crypto/ccp/sp-dev.h
+++ b/drivers/crypto/ccp/sp-dev.h
@@ -41,6 +41,7 @@ struct ccp_vdata {
 	void (*setup)(struct ccp_device *);
 	const struct ccp_actions *perform;
 	const unsigned int offset;
+	const unsigned int io_regs_size;
 	const unsigned int rsamax;
 };
 
diff --git a/drivers/crypto/ccp/sp-pci.c b/drivers/crypto/ccp/sp-pci.c
index ede6ff9ad0c24e3207df0f8aa449d6b7b8ec5744..7cfbe69b5667b638f608b6139c42617cf0d43fcd 100644
--- a/drivers/crypto/ccp/sp-pci.c
+++ b/drivers/crypto/ccp/sp-pci.c
@@ -232,6 +232,8 @@ static int sp_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 {
 	struct sp_device *sp;
 	struct sp_pci *sp_pci;
+	const struct ccp_vdata *ccp_vdata;
+	resource_size_t min_size;
 	struct device *dev = &pdev->dev;
 	void __iomem * const *iomap_table;
 	int bar_mask;
@@ -260,6 +262,18 @@ static int sp_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 		goto e_err;
 	}
 
+	ccp_vdata = sp->dev_vdata->ccp_vdata;
+	if (ccp_vdata) {
+		min_size = (resource_size_t)ccp_vdata->offset +
+			   ccp_vdata->io_regs_size;
+		if (pci_resource_len(pdev, sp->dev_vdata->bar) < min_size) {
+			dev_err(dev, "BAR %u is too small for CCP registers\n",
+				sp->dev_vdata->bar);
+			ret = -ENODEV;
+			goto e_err;
+		}
+	}
+
 	bar_mask = pci_select_bars(pdev, IORESOURCE_MEM);
 	ret = pcim_iomap_regions(pdev, bar_mask, "ccp");
 	if (ret) {
diff --git a/drivers/crypto/ccp/sp-platform.c b/drivers/crypto/ccp/sp-platform.c
index 3f9843fa77827c9be17b26d8a5e4d2fd2c5e4ec1..a1c230a5d3e08e8a3b606a4a2e93660f732c1b76 100644
--- a/drivers/crypto/ccp/sp-platform.c
+++ b/drivers/crypto/ccp/sp-platform.c
@@ -98,6 +98,8 @@ static int sp_platform_probe(struct platform_device *pdev)
 {
 	struct sp_device *sp;
 	struct sp_platform *sp_platform;
+	const struct ccp_vdata *ccp_vdata;
+	struct resource *res;
 	struct device *dev = &pdev->dev;
 	enum dev_dma_attr attr;
 	int ret;
@@ -120,7 +122,17 @@ static int sp_platform_probe(struct platform_device *pdev)
 		goto e_err;
 	}
 
-	sp->io_map = devm_platform_ioremap_resource(pdev, 0);
+	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
+	ccp_vdata = sp->dev_vdata->ccp_vdata;
+	if (res && ccp_vdata &&
+	    resource_size(res) < (resource_size_t)ccp_vdata->offset +
+				 ccp_vdata->io_regs_size) {
+		dev_err(dev, "MMIO resource is too small for CCP registers\n");
+		ret = -ENODEV;
+		goto e_err;
+	}
+
+	sp->io_map = devm_ioremap_resource(dev, res);
 	if (IS_ERR(sp->io_map)) {
 		ret = PTR_ERR(sp->io_map);
 		goto e_err;
-- 
2.34.1

