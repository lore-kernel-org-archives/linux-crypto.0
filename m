Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797596800;
	b=aJzQMAUBTqWL1pa8Zmvdlotb38wv9UrY/aMgxpaSb8ZFIvZjzmFMTZjbhyO99JwvC3ra
	 IoTFySbMfUAWFgDi+KHL3Z8LJkGFSaIYJ4zCEKLTUD5QOPp+K1oy/5up/nHsud/Rxojet
	 aJkpF7fK+ZSJfmk3Na86mAzpLo8/AzUbaXaTy+frtQ/UwEW3euyFJ4YrDsVaQaK6vJT5b
	 hYN71D3MsMAWQvXyvdjidN34IjGCirde32FnWgWoHrnRKsNxeS2mZGZwxQ9Kd/g67byZw
	 L1cR2lqx2ywAcrbvvHHuZh8m/Jb7cnTpNkHB3B4HCCYDdv5T7jAzr1E5ZvTahg2rLTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596800;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=cQ5PENTUlT3/79vxiHZKY3He4Pkp18jmDKhukXIzHD4=;
	b=Fh7DzUR2C5+r4u9Jbt/Nz8/2f8/gPaDAZKWYxtRGJPmkMhGVyY6O+I+rOJDZQwKRZlKI
	 o/k4PfFdXkTLXXgz1pqH6zt52Kr5lAgVLsDk9RyGPnP2ATqpwxa+lJcL8fPNKTtIA7bPI
	 L8NlpgNjnj8c8kgZCNKrRB7NU+RUm9G0D/IL/SPoziUn0TXuAni1bWntiaMhz/DC5eknK
	 kH/wAoHnja+KP79XHQGJ7pS8DfccVN0RWC+QOeKrKYApJYOu5KZ7oKzBMP3wOtBqHEg48
	 ghjCdPnqSlngm4MNiyO9Gy8L5Az2U87RseLpJCUOz4Z0XokSHJmuf4kp7YuvGZoMmuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=RM0xJ+kE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7740660759A1;
	Fri, 18 Dec 2026 12:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7740660759A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=RM0xJ+kE
ARC-Seal: i=1; a=rsa-sha256; t=1797596736; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=VHA4o2rpph6DLETFCpCmNK6vaDiEvFgppgEfnwwN10EIeoEf6p+tYKUHp3g9FIxfWBinXfuOImzuc8ZpqxWMdp+ESsytMdjZ33oCz3VJocB4KBdXw9z6cNQTfnaMHSLFW9qYEp9042sfK5igEHD658i31L4OeVBmtZEFTuKZz9k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797596736; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=cQ5PENTUlT3/79vxiHZKY3He4Pkp18jmDKhukXIzHD4=; 
	b=Nqq4qHaYdilTbaCMPEE8VatYvMPukCVe8eTpfSVU1SPS9+aoWxv56C2UjuaA2OEfRe8wKNFtBgquR/GalRe25zswyTdjwWBfDBzr//75W5Pw7egim6M7NWznJNAmUvT0DMx8qnUBPCtgvYIo59iM+Foh4sIXf1olJvMOSFOk1Og=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=RM0xJ+kEHuaBQ+EDTvVfj7wpiAE13DAOnW1w5CqrvRpmPeqqV/RFVTKa8tT4A+twq1RK1/K57+K47f6/ft2wPdmPSdKHFbRjevKPWWmsuBCE10Hk8LAHIn74V6Hvr3rMCpSyGAkMs8HdqOdEM90HTLLt9YXIWZX9nzovHo6GdS8=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=cQ5PENTUlT3/79vxiHZKY3He4Pkp18jmDKhukXIzHD4=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797596734331163.2523050486942;
	Fri, 18 Dec 2026 17:55:34 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Fri, 18 Dec 2026 12:25:09 +0000
Subject: [PATCH v3 12/23] dt-bindings: soc: qcom,aoss-qmp: document the
 Camano Always-On Subsystem side channel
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
Message-Id: <20261218-sm7550-soc-id-v1-v3-12-33971f121835@inferno0230.in>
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
 linux-mmc@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Document the Always-On Subsystem side channel on the Camano SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/soc/qcom/qcom,aoss-qmp.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,aoss-qmp.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,aoss-qmp.yaml
index 6a817a1cd395..d060d5095cc0 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,aoss-qmp.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,aoss-qmp.yaml
@@ -25,6 +25,7 @@ properties:
   compatible:
     items:
       - enum:
+          - qcom,camano-aoss-qmp
           - qcom,eliza-aoss-qmp
           - qcom,glymur-aoss-qmp
           - qcom,hawi-aoss-qmp

-- 
2.56.1

