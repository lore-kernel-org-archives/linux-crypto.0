Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797246509;
	b=5as0RijBDG9q4iRvgZCX5lufVl9hedFcUPy6w0KRyYIpZAjNYxDr5hG3LNBXPaPab02D
	 80LsycULprz7OyjKYGwhcVdDK7LsruYSCee4jyXCCXPBLFnTUdErM+TW5x0kJx+5uCjZ9
	 RitEi3fJENG65rztZpuhjDklR7iHmUlE9XW1vFUw54tlbDLfnCoNsMIarowe4J2pmfbAL
	 UFaG3isp3Nf1mu12zCf1gXVYMNsdo6TveV4N3xXsh0VFDflHUICNFGd+wymDcwuqAbOyb
	 PsUqeE1QSKX/RZr12zHrnBqRQtUUkxmPQUiPprEbCErpdxe/rcgIWkwVedmnme2mEmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246509;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=VWnYe+WN4uiTIcQDyTjxikjaPdBrmszeBgdT1tXjp5k=;
	b=IGL36NCyd3I0bEwFV0aSSTKBUc4MBCexYxunWnoS6wbtuZwRAzEYnQU/7Vj/BrIQZQDw
	 Jh9ul99FNNYnW/kl6bwbXpn6mzCjtGNUzVk+mZ3OopQe1SIrmclNdepOl0uPFTsuunTPS
	 da/hp3AMuEh8bAVreBm5oWAXLyoUJA4wj+nGErLaVDSQKQswYO1Tok3cW56LUoGPbUMID
	 SOKy6NTp9QShHcdfiDjYDFPL9YgmLKxeYqL734loZFMCC0VJUOCq6f/g02mpRBXRGAj0y
	 3EINVZG9HP3AT4aNsbMc8JHUOb9XKwxHsS2pPvVNQRzmbJGRCcH/7RNpqfBBmaMpYXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=JERo+fkQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1BD560A3833;
	Mon, 14 Dec 2026 11:08:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1BD560A3833
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=JERo+fkQ
ARC-Seal: i=1; a=rsa-sha256; t=1797246407; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=fXjUAcCnflL+znzfiEQuyASvR9FO0OT7aI71K8DVFDHDnOm4IrC3pIC0plpQwwwBP6Bz6RgoH64bwYSOMZpSH6nTZRx5LmDfgV9EBriRU2fZGtF3rgTtfK5dSVLEPJtTg0xPESDyR57Ibij5dv70cH+meNZxQUASGTEE0+7kSWY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797246407; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=VWnYe+WN4uiTIcQDyTjxikjaPdBrmszeBgdT1tXjp5k=; 
	b=KUSmzP70Yv0zHOr/eWrER0BrhUyNA1DdbKRVgQY3JC0JS9E3maD2Tpawsy3LiRln711oxFZgYQ2Wmyev03t3OdL2tNE7+WXD0pr7IGgPYjSXS6MJqU9Zn2bdAtHUXZu+ZFtKRHRiUhNQyzSPb9aA5XutzmWWRTynd+Kcus4eDVE=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=JERo+fkQUEjMSPeJfyW09SkTrLVrnH9K5MPLBTeIiiLrDZXiI9IkBLK1yxyWqqj8qj9CqNEQbJzAxJezE+wtnJQcblnMJaxB6wfWwA0tRnir0qaScQaORF1Qk/xqjEtLX3jTAKCe9a+QH3W9k/6ugwcNpZ0YZCj3yZQXI0rqFdU=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=VWnYe+WN4uiTIcQDyTjxikjaPdBrmszeBgdT1tXjp5k=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797246406964857.7944649844549;
	Mon, 14 Dec 2026 16:36:46 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Mon, 14 Dec 2026 11:06:28 +0000
Subject: [PATCH v2 10/22] dt-bindings: firmware: qcom,scm: document Camano
 SCM Firmware Interface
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
Message-Id: <20261214-sm7550-soc-id-v1-v2-10-05cf157bf454@inferno0230.in>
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

Document the SCM Firmware Interface on the Camano SoC.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/firmware/qcom,scm.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
index fb3da66443ed..7bd1dc1b11a1 100644
--- a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
+++ b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
@@ -23,6 +23,7 @@ properties:
       - enum:
           - qcom,scm-apq8064
           - qcom,scm-apq8084
+          - qcom,scm-camano
           - qcom,scm-eliza
           - qcom,scm-glymur
           - qcom,scm-halliday

-- 
2.56.1

