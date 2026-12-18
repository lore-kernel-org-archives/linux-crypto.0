Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797596788;
	b=08JfZC0hrvh6VU5gYZbh+f1wzxSgriXlp/NwKM/WMtbGsgw6/5P179WQNHMiR9vUm40v
	 zmkzYZb2cKnXxaT3EEZcLVGsAHYQb7zUyNISUu8/9rkhiZd0Q3f0F2U8nBUjJ186Rcmc9
	 YUxyOB+qrQQdPxpFwTjb/1TyPcHCtXNPtmtvetzyj9/ZqwJvoy1M3ERBgRKTrSnVngQXq
	 Z43XtA1H4ep8ib2Y3VGqrZslxxrDDcwf8qIOIcLaGfUrbne0IXJsyJFHtNzc73HKF+BpH
	 ywpigHD8XQ9Cr6eordRjiAc7J2X2l+OzJEsLV6SxP3Kg0CNvvmTOwczAdqfpJY25Bbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596788;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=SeecGNboX8Y2P6HF4DUP1RQlYCJZgtYa/RRJL3P3xJQ=;
	b=Oa0eP/kEW0HQWg8xvY6OVIhN3u77MxT62E4luM6Gteb/MRxu5fUCWa/wWdx6mWwATBvD
	 1ZO/TsfSsGd9d/s6URjl7/1HfaQMEMLZLZ3ZosXD1GdYpLIWp6iMjEWKQrI68R2dQYCJF
	 AQ/2qiEmj0egbLiso3j9xfX6UiaeUFYotkKWp/lC2KLFZn9JFU3DURC9AsLBVyvre4Lqs
	 U+dE5vExq2i+AcRFSrSSsoeOWtwsui2OtMDGATySpYKc3x6Ds/Z/mAfbyPtDgWapZIuNS
	 faizofz2LLkMKv7FLUUsIp27FTKpVZASvBM5HN0HKTp9KSBu+c5fQHB65ZOP1R0DkOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=ThT0bjix;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 219B0606A696;
	Fri, 18 Dec 2026 12:26:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 219B0606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=ThT0bjix
ARC-Seal: i=1; a=rsa-sha256; t=1797596720; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=dtXZLlJLreXeF2wOuRFYRmWkUMdxf2H73gc5DwOwZxyxEQPyVgXFmM3qNaS/dQqlqIfm5Jh57sDALMbCPYqdBn7pmDrsbhSietZdHFR3JI5m/4Rg+ut3coy8/sKQg+xdaUNphZM0RknNbckyinBWR/CSsUlizRILYmNmZvTVqW8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797596720; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=SeecGNboX8Y2P6HF4DUP1RQlYCJZgtYa/RRJL3P3xJQ=; 
	b=VtWHWbez5NjPxRrNa11/7B6P3JK6oofeadKwrm5w5suq/5I1cSMWG2xOIdxIqedrslEAp+3AneIhN/jYbsVK3SpgvElF1T314GHpTZI47/bWD0VbtuG3bpi4H+gakVnvj3HQ7F1XFww7MAOEVBJzzcezNTls5PKLwmVIOYQs6KU=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=ThT0bjixEldqBXqP1IcPK6QYguB3Lv542itAtDbGq+ME2cmv4bDBRWNd+Xorxw6l0VSBtpz44lQGuMpZpnX4COQSD/CiGaVQcndIpIpUWZNFjqoiYkRJtkCoULVNxXcasfVdDxAUrgpv4baeFOziTjNSKvqp1ArsKxKEfqIxNsQ=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=SeecGNboX8Y2P6HF4DUP1RQlYCJZgtYa/RRJL3P3xJQ=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 179759671929410.62100753691891;
	Fri, 18 Dec 2026 17:55:19 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Fri, 18 Dec 2026 12:25:00 +0000
Subject: [PATCH v3 03/23] dt-bindings: phy: qcom,sc8280xp-qmp-ufs-phy:
 document the Camano QMP UFS PHY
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
Message-Id: <20261218-sm7550-soc-id-v1-v3-3-33971f121835@inferno0230.in>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Jassi Brar <jassisinghbrar@gmail.com>, 
 Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, Georgi Djakov <djakov@kernel.org>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, 
 linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org, 
 linux-usb@vger.kernel.org, dmaengine@vger.kernel.org, 
 linux-mmc@vger.kernel.org, Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Document the QMP UFS PHY on the Camano SoC. It is fully compatible with
the PHY implemented in Milos, so use the Milos compatible as fallback.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
index 10435a0b5230..082896c97f50 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
@@ -20,6 +20,10 @@ properties:
           - enum:
               - qcom,maili-qmp-ufs-phy
           - const: qcom,hawi-qmp-ufs-phy
+      - items:
+          - enum:
+              - qcom,camano-qmp-ufs-phy
+          - const: qcom,milos-qmp-ufs-phy
       - items:
           - enum:
               - qcom,qcs8300-qmp-ufs-phy

-- 
2.56.1

