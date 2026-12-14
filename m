Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797246506;
	b=b1lcOftKkNAGYM8CYpnEOKijlmzgd5FyEJJBWntV06gvh1iOJRHv4uNiol5CX3ksiZxk
	 a++HWJxqW33eo3fcCghVTTY2Dz6xomS9Re3CXjuwTiwRKs7EA4MoxtQCUgia6M/mtOuia
	 FQvlN914ZKYrK/7YFiTqRMzPxHSDoWGC0jQPRHffflE8r2WB7C325pTwX52dE8k3elFxv
	 2uZrPzyT+v5FihTsrV2wijtYVYRIsCfsdomZEODvs2IUp7tlE8PIgoXNcpREN7j6aJNCi
	 m/rEMW/HwDX4PB2h+xpwt0n90s4ndR5cbQNshBp/CDBMmwax51LqtgbtqnJBcsccsrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246506;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=mMOhg+X/d8frXayrFe0EGJxiRCn+J70gFt8spzPYcsY=;
	b=zF7jsgRJP06tDCZmxzB2Uez0nx/G/g1CyMFF/YwseMQYK+P4X+Ab5oQMPcJrFNZRi64b
	 SgLnyFy3iZoIMOGPqfE72B4msK4mZl3hsSmxArRS1u4/QF/3o0jtONWyC7GMBqNSbONci
	 n7NJMU1UHRdQBG1rt7d+SI8f+0mNQPCDtMHn1AIa4zGwBNf0Evelr6INpC3juqf2wHUts
	 ZHKyQyRnMUdH0s7CxXorjpgN+PKNf8r0Q/Ox2q2r86e3VCp7i2ALrbKhTFpA9v5PPslhf
	 b9hbqqErTiA/j99XJlC5aUPD7VcB5MTzuGWUF6ab4GO8hf97UKXrRvhtSpIgeNpFRGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=AW2DVq5G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58E2C606A6B2;
	Mon, 14 Dec 2026 11:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58E2C606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=AW2DVq5G
ARC-Seal: i=1; a=rsa-sha256; t=1797246399; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=Rm6LdsQR/wpS9+mlhWRPg9KFauwTZRK1kbq0vFmgIMzcxNctpjQ/JeSvtCPlmD+jE87HhZck/Saw27bSx4qF+AVuesQmGB+rEedmT+NKXPuLrSv8ogi/YAzwR7zhTfWYsN4OvermUb5bNiCatjPL51IQrFLIEfNLgAGy4EVSTdw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797246399; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=mMOhg+X/d8frXayrFe0EGJxiRCn+J70gFt8spzPYcsY=; 
	b=PVrLo86A8sSDMS1pHkljGNyDgYCCPUYhrjgjGkP43ZCyVbhUKbCjSMilbOuJG+UFnAiO3yYiYlDFZ2DAtAnZT78sxUcOA3njnQdbBBWF6qzEoSEJ1ombYqHhIUkcdUasKAC4yGTj9ZeXGmbo0l/J2ISjZcgG3xHCwWspMgucgvI=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=AW2DVq5GXXqz0rC2AvVIf0Qdc4OCZTbNFAcAlzUSPjJt5m/zSDntPKV4qDW+KeEm0veN5qs/qWWk4CSjhlg+eCJaYLFENsYhnsylYteNLm7GV+M5oRBbYsxJ4657h1Gy0d93FEsgtPRePx46906qSMgI72aTKzyiQLQKszAXXUg=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=mMOhg+X/d8frXayrFe0EGJxiRCn+J70gFt8spzPYcsY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797246398384199.16389858509524;
	Mon, 14 Dec 2026 16:36:38 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Mon, 14 Dec 2026 11:06:23 +0000
Subject: [PATCH v2 05/22] dt-bindings: arm-smmu: document the support on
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
Message-Id: <20261214-sm7550-soc-id-v1-v2-5-05cf157bf454@inferno0230.in>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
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

Add compatible for smmu representing support on the Camano SoC.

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

