Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797584901;
	b=4vJHIpnfFc5gGiruorPR9XwJq99ZUD7yl6vJA1N3VdBePPDqXUXv7VopLrKjf7qnxkfi
	 YGv4D1cyo/0Aac0YWG9bf+BdwoJIawIf2fIFuMVGZhi2YlrVYIzk77dlpbVYeS8KbF995
	 aBmeifn2bGD8a1EtRVq1L3L2k7v8JNKl75feo7AXh8e5WIbsZRu5n+CTujm5vmAEkNWUC
	 shFihMeUCmUHFeSaBPeYK+A0ELNIWKlxyK2oa41DIU6tEz48SnNiUR5IBhshadaFDQWce
	 SZhQnAzFEzaXVbOnjwOwJ97Vzj6/YFJIis+VMvtiy2DjPBFXtxzcmR20Zg+PCc4f5Ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584901;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp:X-ZohoMailClient;
	bh=FsMLGl+brDCiPdklJ/9hEBXvZ8/+m9jee5h/LK7/LAI=;
	b=rS1hVhk0uvRZOFaJV79eZC9IVd7CjXSCBr9dqSE4ugHsZkF7ago2SEjpITy495X0Pq2G
	 9ydoNuRWee3MqjduvtMnnHhR3170bDViB9wbQh4bQ3q2keJFRXfXXC8VlCni2IVL20y9g
	 AbGAwCoIJ4GsGPTxY54am0qfvGoRk1P+pWn0mqj/DAJ+7eKiItAiGUyB/zasMCRSwlyo0
	 odL0q9NGD9QTwH8WkXjvyt6CPCy5AFEK16HtBReWLj3iJJV20DEFCYZfpAX1hsa51Ox1g
	 OMOlscQyxwQc5JMl9kCFznF31pEsA4nogq2oLSTVX0ADDNwcXBcoYz9qBHx3uNk4iqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=UCInTYdW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B99AF606A32D;
	Fri, 18 Dec 2026 09:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B99AF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=UCInTYdW
ARC-Seal: i=1; a=rsa-sha256; t=1797584802; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=D+0pML/vc8siSEtVjvnJcFI2NVDOYa6Vh6de8B9iCPJlfo+I7iUSfjtPbQKYtAB3qR1vrhwDw5wg25LEdsBUS81nhX7lrb2g6NZ284dvQ5uLJnVbs7j2+yuySz+6BRB4TsmZrOpsoz4V/9rMkPdBVFHVcDZTS5zQFmvCfit+zkw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797584802; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=FsMLGl+brDCiPdklJ/9hEBXvZ8/+m9jee5h/LK7/LAI=; 
	b=CkSkIxqzFZk+z1O5FPzqnYWJAF2X0s2p9lCTC7h+f/suVmgxQvj9qgfAeO1OGB5wIYEU1waMv7AA6oteXsAQGH/EmAFC5HbkzwQX5xU92uQhhiCbIlUxOExQzR+ZaNJWs+Uyml9MH6TrJ0fvuHGd19SH3R1ggjE1l3n/Ttq88Wg=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=UCInTYdWLfvTGqwrWkEnPKjuwg00yOsfOPSDz1gCgeP3505HDMIGfGYrhfrr1gsJNpEu2chiMaz3vHFs+yem/dT3c4+wTq2MMP8D8z+d69XEmWu644t0YhpdYvudWyVJ3iEKgBIyjTJepV2xvSbU7a2mt80qk2C7XSXZQIq3sC0=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=FsMLGl+brDCiPdklJ/9hEBXvZ8/+m9jee5h/LK7/LAI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797584799980805.0641447362975;
	Fri, 18 Dec 2026 14:36:39 +0530 (IST)
Date: Fri, 18 Dec 2026 09:06:30 +0000
From: Aditya Choudhury <mail@inferno0230.in>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Robert Marko <robimarko@gmail.com>,
	Guru Das Srinagesh <linux@gurudas.dev>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wesley Cheng <quic_wcheng@quicinc.com>,
	Frank Li <Frank.Li@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
	linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
	linux-mmc@vger.kernel.org
Subject: Re: [PATCH v2 05/22] dt-bindings: arm-smmu: document the support on
 Camano
Message-ID: <ayT3loizQrS51hjE@inferno0230.in>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-5-05cf157bf454@inferno0230.in>
 <20261218-merciful-chinchilla-of-serenity-eda72a@quoll>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-merciful-chinchilla-of-serenity-eda72a@quoll>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/297.557.5
X-ZohoMailClient: External

On Fri, Dec 18, 2026 at 09:44:20AM +0100, Krzysztof Kozlowski wrote:
> On Mon, Dec 14, 2026 at 11:06:23AM +0000, Aditya Choudhury wrote:
> > Add compatible for smmu representing support on the Camano SoCa
> 
> Which SMMU?
> 
The APPS SMMU (MMU-500). I'll add it in the commit message in v3.

> Best regards,
> Krzysztof
>
Best regards,
Aditya Choudhury
