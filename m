Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958350;
	b=PwdvZQfE62torma0bhY+2P7pwsA5tKiF5tchicggY7xiXAWv5NJ+sxqIv79I2UXYVTwj
	 L+dlOsNmLw0/jfJntKW28TmPLUaV/mT66FWPMvnN0njG05wp1p2svDrMEoTNDu1rsDR79
	 aemvpFA2urfIYb4otdTH+OS8jgEWNmnbJg75dZVhJPx46Mr5YDFdOBzpRm9OFCTvRG02A
	 UYk0IGI+ywt8flSIC3VmSRtAg0wh+l6ZjVg1VfRIZEzxOUdZ+Jr0VBC+Plcz0BExvGgy7
	 ztpRjZ6yLfC2tEqk7UuJXDne619QVXAK01+/wtllH1eFf20hjNaAECV0wIEhQPqA2hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958350;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=pJbuZBtLlGWuXyvkytoZplC6xUIsIAyVm7S5klvyqEM=;
	b=iC4HkguFtakxkvsSpVZsu86K/dYgmhgvAIOHngR6X1w+ki2loxhd0q/B+SbCmstkic6/
	 hKdQY2Fv7e22EBZEkhVTM+II8s4WwMPkX4iwN+5pMPV0rsQUoGvi8HZkVncfx8bFLFsCO
	 WeJWQ4WwjiHhODUknvKNivvzKJ+cWb255BNYrhkNUPHmOaWPox1Bz8Bi/tKTG3D0Q1TyZ
	 g34bpswAeIefwsc08n9tmRy4Qk+Fkbcg/QqQf2ppxqJ3IyntnB/oP8/5XRNUaflbjtp2P
	 XF6mIqA3pIAe72ERFe5uU+62YWa089OE5FcucNKFdaMFHjPJWRkhGIFNLSs6W+Ogphw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C46AA606A31A;
	Fri, 11 Dec 2026 03:05:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C46AA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=pJbuZBtLlG
	WuXyvkytoZplC6xUIsIAyVm7S5klvyqEM=; b=R5YlrSocuTSYD1RYO9KXLYsjIK
	njNxWfFPyNYqPqdKJjnAZXedNuCxqsDFVtSd0+8xWDWFfGVF0xi/ZuAzhSfW3xi1
	eTH0Hy9FxqjFIHNbvh/sUWeekwWd4tKGrweLKrTr0HQFd9pjRczgOdDIV1eUT6/2
	YTW5qZxMS6UQVameQ=
Received: from q.localdomain (unknown [113.200.174.35])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkDGj8lwaBtrrLYiAA--.31937S2;
	Fri, 11 Dec 2026 11:05:30 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: Tom Lendacky <thomas.lendacky@amd.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: [PATCH] crypto: ccp - Reject PCI BARs that do not cover the register window
Date: Fri, 11 Dec 2026 11:05:19 +0800
Message-Id: <20261211030519.22853-1-23159100078@stu.xidian.edu.cn>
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
X-CM-TRANSID:BrQMCkDGj8lwaBtrrLYiAA--.31937S2
X-Coremail-Antispam: 1UD129KBjvJXoWxAryxur4UXr47XFy7Kry8Zrb_yoWrCw1rpa
	ykAaySyry8trs8Wa1Iyw1Uua4Fg39a934SkFWUJ3s8Zwn3XFW8KrWakFy7CFn8tFWkAry3
	tFWY9Fy7Wwn7JaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9ab7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26r4j6r4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x0
	82IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGw
	Av7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48J
	MxkF7I0En4kS14v26r126r1DMxkIecxEwVAFwVW8GwCF04k20xvY0x0EwIxGrwCFx2IqxV
	CFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r10
	6r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxV
	WUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG
	6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_Gr
	UvcSsGvfC2KfnxnUUI43ZEXa7IU8ivttUUUUU==
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAQUECWsau39NnwAAsu

The devres conversion removed the PCI BAR length check from the CCP
probe. Mapping a BAR can succeed even if it ends before the registers
used by the driver. For PCI CCPv3, the register window starts at offset
0x20000, so a short BAR can leave the first queue mask read outside the
mapping.

Record the required register span in each CCP version descriptor,
including the last queue or configuration register and its access width.
Check that the PCI BAR covers the span at the version's register offset
before mapping it. Return -ENODEV if the BAR is too short for CCP.

Fixes: 970e8303cb8d ("crypto: ccp - Use devres interface to allocate PCI/iomap and cleanup")
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
 drivers/crypto/ccp/ccp-dev-v3.c |  4 ++++
 drivers/crypto/ccp/ccp-dev-v5.c |  3 +++
 drivers/crypto/ccp/sp-dev.h     |  1 +
 drivers/crypto/ccp/sp-pci.c     | 14 ++++++++++++++
 4 files changed, 22 insertions(+)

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
-- 
2.34.1

