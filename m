Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797911980;
	b=hVrF5GB7DelRdcHhweTP4xXzC4XSJ0lgkWeaB41cHeRjBcpwOozIQ69QGHGmSlETX3Li
	 EscpE/s0kVG/gV1AwBt+mKPAis2DrpdJn+HItzlSAG+jeO3xMMmcDWltn/aH4OrtEf1ci
	 DmpR/hAoVipw5OYqCygn8MvrfcForBruC4OK7g0o8Z15v7Fmz0pgurpQNPP88EYkvaz3i
	 rhKZcvDoxYsQOq2PrBGZvm/5cMPOMtO0IascW5GjUm/VVBTAdPy73wBhRbgokDJLspV6e
	 1qrcZpgOhLCFbt7s/MaFp8/m1jgs5ZaYvAZSZm/kR535ITgwR/eMeqtmR8kRoNxYFJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911980;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=ShWTPIA1SalGD5pnxiXXAOXZff1vP1OAkUr9RxELpuw=;
	b=YeTdXptwHvkf4we8RwudNI7c2rt/bfjoyAaoPVZDXvxM6pKgv2uvto8F2n/U2Gk23tqS
	 3if6IMqLH5mFBoY+9AY7kfdteb5i+HaHnm6qzcHTjwbB/3qYYRtbx3up52ep7qH772330
	 6qb910glshGpzrH/qc8urO1TrwMwDR7MAJs9W9OCzHW2ALc7Y/NWL7aLDguzAcSV69+c2
	 kWIg3RMqqh9e0hSH1FLn1wD0g5kaP4NS93ufiVp/S+kjh44F8neHC/obIGuGxi98VnMKc
	 //CRPWsUvdOM6vUF6sbeVeuEr+dLG9W5fWYqSSkWdjeLcu4qbFFZ/uAwbJJTKBjwZeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=EK232V9s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.50
Received: from sender-of-o50.zoho.in (sender-of-o50.zoho.in [103.117.158.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 101CE606A6A9;
	Tue, 22 Dec 2026 03:59:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 101CE606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=EK232V9s
ARC-Seal: i=1; a=rsa-sha256; t=1797911921; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=bMcLjbVgw8kFcopxosKCLmXP1HH8+rXv5DHFH5oTKw0ErmY/7GiNs44loKyV45d8WVaLeRt6txa0IAgmiRN1cJlK8+d+phtgarxkyUbpI2RvCt8KA5NryxbzE7tgZ0hLoi7bt2gPgx86zHBl343oDmhzDtyVVjNBD9fWijw9BqM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797911921; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=ShWTPIA1SalGD5pnxiXXAOXZff1vP1OAkUr9RxELpuw=; 
	b=IMjk4nLJn3d/n5JouVhq/U8zgApldY5ot7ddGtJAQ7Eu/lVyygUl1Qkh1ow759MrUxgikUI9P2VueU9qZ63EgKYtlJBf6nEd8doS6Ut6ezu5yhyS+gTzyh2zieZ4vF3QcVfSuhL/k3cDE4dkT2VE6BGCC1cJ2q/qvs/yIftAYGY=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=EK232V9sZ/B92KSgkAikojH50ITzwIf3e7Z5ol0OmINwfNejiQot3Z8THV3gdcfv1RH2jORfRmd2AKxmODKGb0W1AJNdw3lM36Zy/nfyl/3ZXnKFfe8Xik9VcMIVa/3/3kpUtZHz4EeOAZdcV4yom7gdzGe5QJu5kprMz0KYt4o=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=ShWTPIA1SalGD5pnxiXXAOXZff1vP1OAkUr9RxELpuw=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797911920035281.9396532440654;
	Tue, 22 Dec 2026 09:28:40 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Tue, 22 Dec 2026 03:58:13 +0000
Subject: [PATCH v4 13/21] dt-bindings: usb: qcom,snps-dwc3: Add Camano
 compatible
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
Message-Id: <20261222-sm7550-soc-id-v1-v4-13-69333fbc3230@inferno0230.in>
References: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
In-Reply-To: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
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

Document the DWC3 USB controller found on the Qualcomm Camano SoC.

Camano has a single, SuperSpeed capable controller with five
interrupts: dwc_usb3, pwr_event, dp_hs_phy_irq, dm_hs_phy_irq and
ss_phy_irq, without hs_phy_irq. No existing interrupt constraint
matches it exactly, so add a new one.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 .../devicetree/bindings/usb/qcom,snps-dwc3.yaml     | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
index dcc60562c585..35812ddfd861 100644
--- a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
+++ b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
@@ -24,6 +24,7 @@ properties:
   compatible:
     items:
       - enum:
+          - qcom,camano-dwc3
           - qcom,eliza-dwc3
           - qcom,glymur-dwc3
           - qcom,glymur-dwc3-mp
@@ -364,6 +365,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,camano-dwc3
               - qcom,eliza-dwc3
               - qcom,milos-dwc3
               - qcom,nord-dwc3
@@ -545,6 +547,25 @@ allOf:
             - const: dp_hs_phy_irq
             - const: dm_hs_phy_irq
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,camano-dwc3
+    then:
+      properties:
+        interrupts:
+          minItems: 5
+          maxItems: 5
+        interrupt-names:
+          items:
+            - const: dwc_usb3
+            - const: pwr_event
+            - const: dp_hs_phy_irq
+            - const: dm_hs_phy_irq
+            - const: ss_phy_irq
+
   - if:
       properties:
         compatible:

-- 
2.56.1

