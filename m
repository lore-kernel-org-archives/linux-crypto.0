Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795959828;
	b=su0/rMOh0EAhd0KcqwbwAw1GXDVzawJDbe+j+0FkNE+VME6/3VcmLit433+/h4/qrhLe
	 FrnxYpGcuU/hywA0Jnhlfr28wkD+zYOI+yN67QQcQkTvRM7Q1cvDu2FVOuQSN+4NfuTQs
	 euIt+hikQRw4QDqWc8L+sku6d0+k4P9s46bkOEKxbgZwNF7Lc7zQGGPnOayYtrgAWU6PK
	 4yNPt5zSqBqxMXUt+zxo23laXBAQ5c+hSE12sLErIahbteD/8PqrlaOGGqJXVXLfJbWFA
	 4B1XYmqCn96fGqSFe4E2U0+Z35LadJjvVMSWltRAU8jNwRWqDXsccYRAYLjGwlMauRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795959828;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+CyVXCN04ryZx5wWnI72AH5B/0w8MjRG6OOicgHXUPM=;
	b=RfyOcFqwuqYdNA+T2zIt0CjctxoAJ2SecxGFzuII84YketDsam/G6O2yYGxNSib3CdSF
	 U17rjlC198kOcilvfDbqjYddtSNyMH1DnG2CZHgSE9cK2n81Cho9jE+RGdRw64IU2RCTm
	 77pz/SqC542osGc1laVsl8L7utJhONtkyAycHHdN84/EUIlbm5xG7RF0l83C4OCH2rtz0
	 EhnIjSAUJJNG5b6XAaGU12UP8v76IP85WTO/WYVr6+Zj5+Fo2Rv4h25r8hLGaQjgRZQ0k
	 /rFGpIxz+1xYRsHwGRuWenrnrCpqu0SN1gY+9cIfCXsnhntf1ZoNOtneI07BZHVA0LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Eye48woA;
	arc=none smtp.remote-ip=162.62.57.137
Received: from out162-62-57-137.mail.qq.com (out162-62-57-137.mail.qq.com [162.62.57.137])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93402606A31C;
	Sun, 29 Nov 2026 13:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93402606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Eye48woA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795959822; bh=+CyVXCN04ryZx5wWnI72AH5B/0w8MjRG6OOicgHXUPM=;
	h=From:To:Cc:Subject:Date;
	b=Eye48woAwTosaPws5ffuft1Tkbjv6qtEj+5hoO/E9VOHCmPOPmaBNN8PE110dN7iD
	 xESM/RKZgAFtgbPXGZ/+eTuAiB8iYStTQpnqIYEJ7RVOxwVKXhmJUYB9h6Bfuk7mS7
	 e+yDhdolJFgQGy/15MHs22GGjjvFi+ox7nQGG2QA=
Received: from ws006419.mbzu.ae ([5.195.0.150])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id AE63B8B0; Sun, 29 Nov 2026 21:43:38 +0800
X-QQ-mid: xmsmtpt1795959818tl8n2scr1
Message-ID: <tencent_E83A64A52E8D1310A0E3AF63A564FD441106@qq.com>
X-QQ-XMAILINFO: OPDQNGCUQ3qLoiyE+TQo2PJHSGSykrbGf0nXLsCuhrhulyu4WEDZTuVhdZiVUh
	 wm7/VaK0+TwK4/8XkJxAKwn+NhJLukW6/7h2pLD4OOLVNGBuZt+1h5RiVzwDXi5pcXewOCcJb8Lo
	 GHI9IUbdToFMh6UlzypaNgg6A3r3ypPzgcYIj900PfJ3BfDdzMXeHxMasGSuxzmgTeESBouoeuhP
	 acwAGK+jWeQXEg2kds2MPI+uriEZnhZbjsCGx3FARx2oCVO1tbgfDcfHYHsn1if1gmF+qN/nnSX5
	 xoBXzGyNOv/zb2I4it/+5dXiWUg79BiKTalshUELhsAwcH6j5QAWVcCStjHEfb4o3k4uyRNZVV0w
	 UoiZa3EgZ+V4UJEP/5sT7rfa2QljvgnNwr2M3Yd+q+rR1Q+p2zW5TtW8iGGaiVPkN9vRMQaBvmtM
	 v095o8hwDCorx9Cu6TKdX4JW62lHSygMrHsECkqit48hiJ29lw7Qm41Yrazej6byPPVAstnKNxew
	 leQpJZPuvDAL0lJVRwGvaOrq8U5gXSJrK8ffVc9d7F+nF1dBd71PWlXywiQZpG+o0uFi9x3ywOxH
	 WgHCR6PfL7c/3kBDQMe7koVI2yDEXM6bmj9vPFL388hqlXMK4xfYGBdDMN+2MK3LdFKUROSeJ5Re
	 UP+5+WXp0dM5seHFAU8AMypPMR8jdDAQGh7zavREXOnYgq1HuzG0KmaNx9fJe/xfd20vibKIB9Vr
	 grqKzllILtMndhZhPbwyYlw10HZmq16a12fSXYRaWfAI8yUzE67jTMyMPW+YJC1OPliFleAH7l7k
	 m4hLnUEVY3w4RmGdmuncwq4NERrAlpB9AByMu2wgGOxJ3JevQr41t6XbIMKXiM7XOEcvA/WWGpTt
	 gIx4LDly3/QYYKep8H+PLwSnA2ojzylyVoGRfTAtqyuBDZ16r19IBHkajW/0Q2yvHE6Ksn9nD/rD
	 ixfBc0/4CeYj3Fx7sLsCHEMfy1SQSDGQh4FTaxRL0zmgu7zbGpPmnY/oq7ojltFbUkl3t5z0BU9D
	 mhmGu7/6gyMFSuBd42
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Jiawen Liu <1298662399@qq.com>
To: Olivia Mackall <olivia@selenic.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-crypto@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] hwrng: imx-rngc - fix runtime PM setup failure
Date: Sun, 29 Nov 2026 17:43:37 +0400
X-OQ-MSGID: <20261129134337.1503782-1-1298662399@qq.com>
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

devm_pm_runtime_enable() can fail after it has rolled runtime PM back to
the disabled state. imx_rngc_probe() ignored that error and continued to
register an RNG whose init callback requires a successful runtime resume.

Hold a temporary runtime PM reference while setting up managed runtime
PM. On failure, drop the reference and unwind the manually enabled clock
before returning. If hwrng registration fails, use pm_runtime_put() so
the managed PM teardown suspends the device and releases the clock
exactly once. Release the reference after successful registration.

Fixes: 7a96a64e8689 ("hwrng: imx-rngc - add runtime pm")
Signed-off-by: Jiawen Liu <1298662399@qq.com>
---
 drivers/char/hw_random/imx-rngc.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/char/hw_random/imx-rngc.c b/drivers/char/hw_random/imx-rngc.c
index 8dfd7821225c1..948f3ef9e8d69 100644
--- a/drivers/char/hw_random/imx-rngc.c
+++ b/drivers/char/hw_random/imx-rngc.c
@@ -312,13 +312,21 @@ static int __init imx_rngc_probe(struct platform_device *pdev)
 	pm_runtime_set_autosuspend_delay(&pdev->dev, RNGC_PM_TIMEOUT);
 	pm_runtime_use_autosuspend(&pdev->dev);
 	pm_runtime_set_active(&pdev->dev);
-	devm_pm_runtime_enable(&pdev->dev);
+	pm_runtime_get_noresume(&pdev->dev);
+	ret = devm_pm_runtime_enable(&pdev->dev);
+	if (ret) {
+		pm_runtime_put_noidle(&pdev->dev);
+		clk_disable_unprepare(rngc->clk);
+		return dev_err_probe(&pdev->dev, ret,
+				     "Failed to enable runtime PM\n");
+	}
 
 	ret = devm_hwrng_register(&pdev->dev, &rngc->rng);
 	if (ret) {
-		clk_disable_unprepare(rngc->clk);
+		pm_runtime_put(&pdev->dev);
 		return dev_err_probe(&pdev->dev, ret, "hwrng registration failed\n");
 	}
+	pm_runtime_put(&pdev->dev);
 
 	dev_info(&pdev->dev,
 		"Freescale RNG%c registered (HW revision %d.%02d)\n",
-- 
2.34.1

