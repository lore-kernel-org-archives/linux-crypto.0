Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797246515;
	b=gmGCTuayO8BV29g1kMLxha8UfZofTx/juS+23JryPOvJlyiOsh7dI/GiO90gu6xmdf9h
	 YeDDvNsi/HyAR+IVxQ2mYoGE2Z93ixHavwfoRD5z04/wLgAsTIIr447YuSiv/+XAdx87c
	 +pvNvAXnVt14Xwt/K5kw1fVVibX4nH7H9Hp8MdzmSYBMF751uWn/HR+IGmSPO0iCKw1TW
	 u1kzyDQCYLQqSmdqbxIVd4LCdfow1pjZDd6229o5cgPBsqewqHv+blBA19EJGlz4wcYTd
	 RIkkZviDVVOasVtWgzcu1htHDR2oKWAM3Az9TrPlwL5g7vTTlB+Wiwe0OwYSifvWe3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246515;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=LBecdQq+hGdbul5YyIM4Ks5ATvDzvFx3ZC3JqUV0TIY=;
	b=K2YUJObZ1lOZ6sK9yzWMBhyTtX56wT6qYPeYWxl8YcUdbMO4UeMrQfN+TtPY6HEnFf/q
	 XtWWj1ayco5fZ9pk1NHBB4mjzICPyhMFlBi95aLpl8CYfEz6gmuhj9Q3xTQCIuQjCX3te
	 TUn9bmth8VJgixkf4zPk2U66Hv8zFiVQirR+qZfVE6XaGBdq3yFBM4Qrb999PEV2Zyydr
	 pP2mAXWqJwogF95zXRSMJ4gckasWvEJ6Jnoc61uUZQaROUoZatRshBIOuWSXc5ts/TWek
	 33PRZv9XtsdRnZrshpKA8A3prU03HyrKf53b1nfZLTLIZs4ZLiXD8HAP5KknrUwUxAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b="Xw3W14M/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D05C6606A6B7;
	Mon, 14 Dec 2026 11:08:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D05C6606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=Xw3W14M/
ARC-Seal: i=1; a=rsa-sha256; t=1797246423; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=ZD3L/dcRxfe+Rkcqz2SPSEq0LePounq2TL46PrfN8/rgWcCAPdmhKl52G9Fw63ISxfuJhMoXbJ1RAYXqLZtXkwWALERTk/SfgVQJXwRO1sz77RmRTDVa8fgkHOoeDlj0PDX1DBpeMT12BDoLBaOsaD+IRrLHKcifWsebr+z+otM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797246423; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=LBecdQq+hGdbul5YyIM4Ks5ATvDzvFx3ZC3JqUV0TIY=; 
	b=aYtdOuDXhEbklBYsMtm/58sZxRi+wXaAuCDgSfNjDB+AUuvvze2hxm9GWY4e94k1BnJzh1QyoxgFvWmaF+Z53VnXZLcw9RF0+hFAn/6+a8EFUVgQ4i/FS3tJthGnOoBdBbWNJgwLYuE8lkJHsxVj3fJhk2gkI6XA7pvLhe9wYFI=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=Xw3W14M/MoZEOxQw1z/izzlMbZhTqhMisWMrM7Wd9LKYRVvraXgNJheBSYXZspzMM3vIj/+VRlCJKflrS7zpvQJLVRwvvWULJ8gM4rWMeIlsRAoHc1AHaJAVvkmwa6YWHGrGIkMHvIVIjo6KJtmcyRS3PK1zOe1OmIWmAUzGtmQ=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=LBecdQq+hGdbul5YyIM4Ks5ATvDzvFx3ZC3JqUV0TIY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 179724642235416.875585988775924;
	Mon, 14 Dec 2026 16:37:02 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Mon, 14 Dec 2026 11:06:37 +0000
Subject: [PATCH v2 19/22] dt-bindings: mmc: sdhci-msm: document the Camano
 SDHCI Controller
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
Message-Id: <20261214-sm7550-soc-id-v1-v2-19-05cf157bf454@inferno0230.in>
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

Document the SDHCI Controller on the Camano SoC.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml b/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml
index cc43a3ea1d41..5baa24b976e2 100644
--- a/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml
+++ b/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml
@@ -38,6 +38,7 @@ properties:
           - const: qcom,sdhci-msm-v4 # for sdcc versions less than 5.0
       - items:
           - enum:
+              - qcom,camano-sdhci
               - qcom,eliza-sdhci
               - qcom,glymur-sdhci
               - qcom,hawi-sdhci

-- 
2.56.1

