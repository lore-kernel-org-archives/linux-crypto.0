Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797911996;
	b=QJMeSur4ZHYDtwDaWySQebh615PqvMNnRI6KbNkMKVYVjg/r9iDttHBttc8OfHzODvBb
	 AuaXpXdYDFDpgKljAtX/wYpZqYcix9XHdEpyvmkTbw0iCq4jvEH8T3C72CM/fMzmBqg6F
	 XEJZlCHX/dezScZpzT6RWLMsP1koCXx3HY14ojLeJUKryLkPyDPZ13Ml0xPEemG1x5k8+
	 XvYj0YDcSPpCn/6+RzNaIdKDuyBprXpp8E6WtgjGuqiOi6nteb9F5IrKH9HjFzllcQEb+
	 mQqZx1S5uVl53JBn6J7w1WoEwViBVaniCRuOFF72+ZTv2PI7/0Gyla56n2SbbOes52A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911996;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=RL5y6RF2DIH6F4tmnX2W30jxxBrraQO4zFqQjakMkFg=;
	b=dkxpwn0AE7fuGv7/3YYa6QwjMUrQYA+heCY7+XuT8kfo39V9Jd06+AiaiUQ/4AeAe/T2
	 zeEk+gPJjCcr72SXN/KSy5vHxXtEhp0CHeWos0DMZ3y5GP6m2RXbYyrFhYDK2lcRPa7yF
	 s7HQ+I/72gi16IlbGHh3hbMX1m0+MnEMRFm3uuUW9Fhi8vPgjyPJl/vICH0TCRjbPtHdC
	 NXd+a2JXiD1pzx5cKbBnjMy1eZ6sWdPv+2W8yuBrjtWEpVqCADOZTZ6VqG4CTcV4MaEAP
	 0cQmDlt07OpG7j9JbUBsnbq1lU0q+XUfY8253jmst7QtQTp72dr1LSBQCuooGm3EsMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=YTWNLWp7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8542A606B43E;
	Tue, 22 Dec 2026 03:59:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8542A606B43E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=YTWNLWp7
ARC-Seal: i=1; a=rsa-sha256; t=1797911923; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=dYN3O+PCAeb6Ddg/GWqH2X0j2AD2PDKbBqSZCTPN75wVII5Gvu2B9Mg8+DeYuQzMRWxITumNJBFD99gVypwYWzAFWJ1iMHvr1KuhBUJQeECsxyclvMhnKw+Oap5sqYVp5zjAvS23+hn6CI08eBBV0ci67hBUns3GxkgCoLVeIFA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797911923; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=RL5y6RF2DIH6F4tmnX2W30jxxBrraQO4zFqQjakMkFg=; 
	b=Dp3oC0m4q1/OuQy2D+BLufRGGrPR5fbYKM5CWQA9jaxppI0z9pU+rRpJEaSoCmcVWPkqbVFU5DjKzvFV4NkaU5BZmRbKtnoJENBG1tlg2qlhuj9uAflAFHFNaYD7eBz6yu1tX5iOgrOCDZyRz0XQ1anwozF6mFpGv/UHLC/rj+U=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=YTWNLWp7seZBd6MUwFNl4JEmxlpvOYEDNTUUm5Xja4daNFNiiuGpyWbolm/vMRt+OeNCtF4t3chzAtj93AuGgbcgi/2MMhYKLe0keN8y15FOLMpstvSEMOAqkjmbQPlg8nYbdeWoGWIrELC+NxJnaOp8WU8zgoMHR1x0ism6E5Q=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=RL5y6RF2DIH6F4tmnX2W30jxxBrraQO4zFqQjakMkFg=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797911921966853.2722038081408;
	Tue, 22 Dec 2026 09:28:41 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Tue, 22 Dec 2026 03:58:14 +0000
Subject: [PATCH v4 14/21] dt-bindings: crypto: qcom,inline-crypto-engine:
 document the Camano ICE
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
Message-Id: <20261222-sm7550-soc-id-v1-v4-14-69333fbc3230@inferno0230.in>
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
 linux-mmc@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Document the Inline Crypto Engine (ICE) on the Camano SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml b/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
index 51068bfc7af6..dbcdd68aea12 100644
--- a/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
+++ b/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
@@ -13,6 +13,7 @@ properties:
   compatible:
     items:
       - enum:
+          - qcom,camano-inline-crypto-engine
           - qcom,eliza-inline-crypto-engine
           - qcom,glymur-inline-crypto-engine
           - qcom,hawi-inline-crypto-engine

-- 
2.56.1

