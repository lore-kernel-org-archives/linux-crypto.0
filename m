Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797246506;
	b=s7UeOWHEWkZtkDM4rGhcPgwCY6UM9uezFCxCISR44fx4RPE6DWrjH+sGYjbG+2wZ23sK
	 KpfMHUh5PYEm6BgzXperEIpUo5yeOaW9jlfiBOnzh22P9W9rNJBKHxIKa9++24ihz9T+h
	 L6hdMhbz96uQxzvH0fTTU71xWq8yOlwaMogWIRKDFMp7ew8/ZczOeWhsJDUDyu8cSmAnX
	 WBP1YTWQc+Pfml9xF4oGtTBQjNGcFWqPmcr3zAUkVpK3/pxPeqpk6L5lz8UM3M68mWUiK
	 p+wNhMey5aEgd4omWiBFT9biFwmcv7FVaoivF4GCM2m3v1SCAuzCJfOeo+1ORAeiFPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246506;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=Id8KsM6ZmnrNWoaCGui7ZL+fq5ddBHwi7EtNH35hY9o=;
	b=gdHiKA1dzb8Vq9G/+0SznvMXVFfMNGbAPC5bcdevE28kafyyE7NqfyNzOy3JPzJnP3wk
	 7ChV4VMOKcE0eUm3VzeaVDM0oqjpg8y4E4mu4blP4YtNwedrFb3R+72/vfIwT7Y+GH5Ce
	 ZBcPb0lK/fHBWpgXxQVfHeMzMdf8VF4HhrQ5BC6u2faEFhe3AUHamC8UeCDJjEgX/o1Oz
	 evJEPywFHB2KfwnVTmE2fhhLla0cim2gPRh2I0nF18aEoJZQVEoWpuTgE9a2fWb0uxQ+I
	 1A1fPmE4v1JLfGpQKl5/pcEaN+aQjcAseCxqUiqUOtsvjjZFHIuTpoc/TYdHctADzyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=UjQU1bt2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B618606A68A;
	Mon, 14 Dec 2026 11:08:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B618606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=UjQU1bt2
ARC-Seal: i=1; a=rsa-sha256; t=1797246397; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=F/nYNUhD51na9I6wgG4x/qvYUhzEZ/Wn6vSFMq8udAG1rLUW2qPzlN1e975A4DxZzf9T2ZaBsdmUOrWM67isaZfcQGYrigOwVmir+YkafyLro56zg+4DdIMekkhDC9G7OCOuXPExAOCGPdqk8FOh/AOhijbRCW+0ObUSrHDFn+I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797246397; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Id8KsM6ZmnrNWoaCGui7ZL+fq5ddBHwi7EtNH35hY9o=; 
	b=EzhwhtfxGRTt1DzjeXJqI9bW5wAHl3HOh8hyp2rhvFeLAc1FDtcHjXSL5FzLeHEx5UIVsojKoY6WGlxryoW1o5PpVj3ytQkzL0OCNBLjefuEqe3EZwz6eq2h4DfZW57NxTCvUJQnXc/nseX54G+p3ynALZUJhE0OyEQpfRneWA0=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=UjQU1bt2t5AsJeDUkcSilWDvL3vCp2bSsy7uVVYDFC3zz354eDnstFbQYZ7cV5XZD0cVti0JxQanZ19x/+WS/uUpovixyQKFR5j+Zs+Se4MKqpxMd93Yq2e6r0kHSfurpZrou15hU8OmNLZaDcuE1De3lOXEQrxZRBFLpMWQTdQ=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=Id8KsM6ZmnrNWoaCGui7ZL+fq5ddBHwi7EtNH35hY9o=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797246396647619.5762678532476;
	Mon, 14 Dec 2026 16:36:36 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Mon, 14 Dec 2026 11:06:22 +0000
Subject: [PATCH v2 04/22] dt-bindings: qcom,pdc: document the Camano Power
 Domain Controller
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
Message-Id: <20261214-sm7550-soc-id-v1-v2-4-05cf157bf454@inferno0230.in>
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

Document the Power Domain Controller on the Camano SoC.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
index 8401d3b48e0f..95a01d37962b 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
@@ -26,6 +26,7 @@ properties:
   compatible:
     items:
       - enum:
+          - qcom,camano-pdc
           - qcom,eliza-pdc
           - qcom,glymur-pdc
           - qcom,hawi-pdc

-- 
2.56.1

