Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797596787;
	b=OIOl+0b2p3EdeZ/ZGBC3KGCeFVFLZIKgyDvloN1YKCfuW0nzLm+e3hoYsnM3+Fw2K5cv
	 L5D+ddkJc718YAB5+AM626/K5odD0Fb+noN7sHmVszWvEJGaEIcLxwL66LOrW59Dx+EzE
	 guDzaR6jIlK8CbglD1oiMYzZJb5qMfDBUlKTJYKZpn0pmQFfiMJl6TV1TGJZzqLOZz0rX
	 ifrZNImPVXwCXsx5+9GlrpgAOwRxrHifg0ws+FNDXofd/3jgGF8mUh6Rx6yCYiPDIIcMN
	 j6XTveVxR8E7Q6o6EzBU1jmoi4giGXqqz4/KRKFfGTzkzggfJb7iV+/zPRA6LP/ExMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596787;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=pcJmzA8RzOwQN1LpukiUb9l23hIyCCUs5JALkKGtOJs=;
	b=5e+aCHrY9mD876wEPNOPyv5TlgyFFpHsDxAtl5Fv/6jfwMWwJmTDpwA5xM4TyKGZDq73
	 fealuQ4UbjDNYHl1gMZcO5JjZX5YBSrxq1ELFN2zYGcs6578ycJ+3wIe204vc9ozIILLS
	 rPQ1kV5ivOxbduaJNyWik646aiiMA2qr7a2KR0JSZIT18uqw8D3hwGf4Y3cBfWXJ6OgCq
	 M8xmlOlTp8IAyUWY+DDb5WINWGc17G0o4Dzh8smJysRc5sz5nq9DcpWR4/MnwWA0b8EzW
	 935C6y7LnQZ/iGoDhJUBu7rL4kMZnKMp6FePqexgJEa2lY1YaQ7YVnQYrSaCxuBYr4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=Ro4H3wsg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46745606B89D;
	Fri, 18 Dec 2026 12:26:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46745606B89D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=Ro4H3wsg
ARC-Seal: i=1; a=rsa-sha256; t=1797596722; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=ZOCm1lWwpWFZyyhOt3+cT9thnLIbpN4mXr4OltZXqjbf8ssgD1fYxO/OXTTnKqD81p0XvcoaSPXA31dLqxGAhlhjsVyDVZ2m6dTW6TccDckwew0KCs5bCEfldzAYj2pfpnLdRRdgw03rXkWAXzevy78+qIRY6IDUfz8FDAi9eRo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797596722; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=pcJmzA8RzOwQN1LpukiUb9l23hIyCCUs5JALkKGtOJs=; 
	b=GLREYfkPS/GbEtg0PVhPlBNSmvQFoPFlol7oV84EjdyHIYk+2AmI5Q+G+WMfzIpaKusFfIzxss0rN9Xz+04XvRAJYaBkVHazNmHToUUDWH3/j56B44noP+Qga6A5XgQLTU++niYYjR1yGScR2LiEzwNlLNN/YrvluMkXiELgIZA=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=Ro4H3wsgvPK+Gg0g4OdGpCR+eugFppWMLlC3Uy3T8Uki3JimUvb1syt8YXmqBvVmKC92x5U3D3ULnzmzOnszaNtbzmaHx8CYlTzik1J0sbVRhGSVhyFY8/lpPqcXPODQd/yXcpeIFGNr94xbcqmpWLwBVgIK6OEfZCKTBrRGRFQ=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=pcJmzA8RzOwQN1LpukiUb9l23hIyCCUs5JALkKGtOJs=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797596720942266.4805627958324;
	Fri, 18 Dec 2026 17:55:20 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Fri, 18 Dec 2026 12:25:01 +0000
Subject: [PATCH v3 04/23] dt-bindings: phy: qcom,snps-eusb2-phy: Document
 the Camano eUSB2 PHY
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
Message-Id: <20261218-sm7550-soc-id-v1-v3-4-33971f121835@inferno0230.in>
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

Document the Synopsys eUSB2 PHY on the Camano SoC. It is fully
compatible with the one on SM8550: it takes the same clock, supplies and
reset, so use the SM8550 compatible as fallback, as Milos and Eliza do.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/phy/qcom,snps-eusb2-phy.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,snps-eusb2-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,snps-eusb2-phy.yaml
index 931cd0e7d297..62dcf7ff871b 100644
--- a/Documentation/devicetree/bindings/phy/qcom,snps-eusb2-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,snps-eusb2-phy.yaml
@@ -17,6 +17,7 @@ properties:
     oneOf:
       - items:
           - enum:
+              - qcom,camano-snps-eusb2-phy
               - qcom,eliza-snps-eusb2-phy
               - qcom,milos-snps-eusb2-phy
               - qcom,nord-snps-eusb2-phy

-- 
2.56.1

