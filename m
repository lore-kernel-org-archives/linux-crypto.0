Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797596782;
	b=O2EgimnKAv2ABQBuArxT2Gyxy8/LEBt9XmUH/1wcTgazFf76c6LNIx5uRGvxBXA1lsHt
	 TGQO/ftdJDtrHUEMfFI6p5WJVRuREiP7O0mvucJ6pdtOKCEj0ZZJMKnR0bRFD9h31gFqu
	 OuyeQR0rDQ6wyDhSwRHCy9jlaoHsQg2geReaOtaCWDYk2zjAS8O0VnEG9rarRtamh+3ia
	 /WvnxFqT53byNh8IX7cMFxuXAQ9ne/q882c3TQpDmyXQRtxw0q5EcaN7aTyU5grmqYFN5
	 qSw+SizEh2EOQtl+YLLRoEwCVfpCrv61LhlMQk0ZfqCd34alzEG2C5rVZvRyE9ZQkkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596782;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=pqCj0re6FwLSoRaahpgVM9gbDoEzisc1ZeR6+Tqlpm0=;
	b=LRsyg0aik+7kpnOtFDl7AgR5BjJZ9ltU9qLILa0qbbRXN5D9c20VFG11ptLADtU8CqUF
	 4dB7x3lg4O2lfP52FUuAU+0bnvGs2cqkLsUtJmQXb8rLt/6jMs05gqmIbIXsUeEp5CZuq
	 6q0kgb8HNFQ1jCywSxW2TM/JR3JvQa7S9WI0kDnPpbSnc6OBRfXgHufhzkjXN2s+WX+lV
	 IQeScTlMWdMZMAdwD+XnVIlfJWgoO5f9OBYdJzSHYrr4dhI0XwhWJfL0Tt7l7sjBv2/BC
	 ChHuRVjdFOtH7+3l9210tLpQ0ygMq+LwugzVPDcXDJMJw/qzCrSDfO8Gv8Ph8GFi9MA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b="BWUrF21/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C82A2606B892;
	Fri, 18 Dec 2026 12:26:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C82A2606B892
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=BWUrF21/
ARC-Seal: i=1; a=rsa-sha256; t=1797596726; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=NO9dqC3Ht/di9ngaDIioeYGdI4nO9ECG5Ho/BoRft5/N72gIpxUT7xmX45DHMR4pJzj+3ZsM2E7q37AhbBIOBmryhUTVbvWfq+fCqCGa1K0Q1BIj+/wAjApLEHH2bgt0tUDFrr9aexZ9nTjxU078h5mnPDUwdBsS3r9Es67/PNs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797596726; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=pqCj0re6FwLSoRaahpgVM9gbDoEzisc1ZeR6+Tqlpm0=; 
	b=DKlDkhDqOeYB1u42pkWX4DbaMUlpJxQg42qazwA4RKKVE78EKzgNp53jS0htbPSBwJfLy5XTwiGt3AlQVBmtdNVEwIEx7pGj2WREtroefq0T7gzM1Nyr3x/t9Teer7muY6Z/dtZ9ox/9dZ5ne1cyVvOLuOTVKa0mM0TGauAAdvE=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=BWUrF21/Q7LJoZ1WI/InpAod8jW9irBjMiuARApluY7S3uunxQANLsTQ42iOYSnIv8f2l179GFVr9SPP/wUFqoQcq9X6JylSTTg68qg2esaNTvs0lFTQZRbQ66zAKAMKnOHih2cw2EBGlPhjvIuEy0kupd0ODzSNtsFF4E6P1Tg=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=pqCj0re6FwLSoRaahpgVM9gbDoEzisc1ZeR6+Tqlpm0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797596724262499.87665273140806;
	Fri, 18 Dec 2026 17:55:24 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Fri, 18 Dec 2026 12:25:03 +0000
Subject: [PATCH v3 06/23] dt-bindings: arm-smmu: document the support on
 Camano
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
Message-Id: <20261218-sm7550-soc-id-v1-v3-6-33971f121835@inferno0230.in>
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

Add the compatible string for the APPS SMMU (MMU-500) present on the
Qualcomm Camano SoC.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/iommu/arm,smmu.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
index 6748351c7812..08ea4de8736a 100644
--- a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
+++ b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
@@ -35,6 +35,7 @@ properties:
       - description: Qcom SoCs implementing "qcom,smmu-500" and "arm,mmu-500"
         items:
           - enum:
+              - qcom,camano-smmu-500
               - qcom,eliza-smmu-500
               - qcom,glymur-smmu-500
               - qcom,hawi-smmu-500
@@ -627,6 +628,7 @@ allOf:
         compatible:
           items:
             - enum:
+                - qcom,camano-smmu-500
                 - qcom,eliza-smmu-500
                 - qcom,glymur-smmu-500
                 - qcom,hawi-smmu-500

-- 
2.56.1

