Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797587656;
	b=mqDZJVnhVJVTFjGxglaMYHLunOpr5xMQrO8ChGfuskO5cXDsb5HsHz6v0yUR0fqagqpU
	 EeKpXukgs4cLpltJlp1yLewR7CX19UsZ+ycZmPBsgOFLDPqEvn2xG2wNx3vfimrtZuHu7
	 FhbEhyGOmq/h/NShCTZGYPX9t6LKP01uLo0+tIjLY/XeNzvnIZH+aLjC9HxHxMsG9+L4t
	 6CzFSv/GH0JGags0g1laHziWjeig8Vs8OlNJ4TpUWaMN5jdy71W4op4GNe60Yc6DPkdz1
	 Jy6AuCWiZ3ZQ6iU8E8yG9wid5Z1sauLOIk1qbEu/cEU6EZzm9rAJvommcMSiUXOXgdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587656;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp:X-ZohoMailClient;
	bh=5IIIvv6vMCwXTGUknMrGzwjuZo1Cc/BCvGa7ZP1Kczk=;
	b=Giw3UhaybTcMiyzICHyEAOTV4ADPNZAnisUfEwBORJalwYcTZHygOA6N4FK6YImfbPHY
	 AWe/Xb9+WYRP4PSzYkbzx7WUFcjXrHuEOcqGSzXx0FC31bST8IdRlm+BKbQmdnwqbZPdD
	 vDUcOqlkL4M4jq8Sdu3g3EUjPUFUT60bWEqm5WM5UmYAbgAuPETZ/oKt7IUESMUn1rfKk
	 G0fqfONWdq/EYocMLIlsSjFdAENo5hPjg3s5YiDFN1DEqbE7gowVJlno12Y3io3rTmbtZ
	 Tv5SjVKPG14w446B+RI+zaknFGbcGM407meDqV6r/MeTcxdkK4Wvuh0CG5hImEZ5EUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b="dc/VLyaP";
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3355D606A32D;
	Fri, 18 Dec 2026 09:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3355D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=dc/VLyaP
ARC-Seal: i=1; a=rsa-sha256; t=1797587580; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=JfSwQaemBMCklntx+CaWoJDRvwgLXQCTiqSm6MFybf38mqJDdt7uBIZO6uBA0hXIQfdeRj9sejUV646cflEPbRAI8eJytwKb+JFdk3Msnzp1i7CeItleUPGdh2WlqUr59QHchl2yL6oLxTK6EERidlzASvjCJM3ekJpMH2qokss=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797587580; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=5IIIvv6vMCwXTGUknMrGzwjuZo1Cc/BCvGa7ZP1Kczk=; 
	b=GJ4/xddNPEmNe+UYy/ykMEH/k9ac2S1E5oEJq9KSEROyQWeow3qruRiMHVEp4KY7EW77mqa89r+K1RrTLfYEJWTVeopYMr0xdiLgmuHq+b1gurJkfZBtKVMNFwyRGrvkQ7L+i/gvy1IOnqSE/hksqZxkpODWUGBVFanMfKuL47Q=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=dc/VLyaPofppOIwNRaRnYH41JH81iqzY5c2sSubZF1p3YUALvsj5i6MOteB5xoqz52ZM7TnPykUlXD4j4opQmc/eLaBoRkEmxpHT5nJ1V31T399gxqBzyCVPtxbmCmwzfUaxfxkCryKuTvhQZR7V3aUzafd7aogAdHQYPjJ88yo=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=5IIIvv6vMCwXTGUknMrGzwjuZo1Cc/BCvGa7ZP1Kczk=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797587577949750.4349189749543;
	Fri, 18 Dec 2026 15:22:57 +0530 (IST)
Date: Fri, 18 Dec 2026 09:52:49 +0000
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
Subject: Re: [PATCH v2 14/22] dt-bindings: usb: qcom,snps-dwc3: Add Camano
 compatible
Message-ID: <ayUCca1J2XC93gQS@inferno0230.in>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-14-05cf157bf454@inferno0230.in>
 <20261218-cobra-of-therapeutic-chivalry-51d71e@quoll>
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
In-Reply-To: <20261218-cobra-of-therapeutic-chivalry-51d71e@quoll>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/297.557.5
X-ZohoMailClient: External

On Fri, Dec 18, 2026 at 09:46:37AM +0100, Krzysztof Kozlowski wrote:
> On Mon, Dec 14, 2026 at 11:06:32AM +0000, Aditya Choudhury wrote:
> > Document the Camano dwc3 compatible.
> > 
> > Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> > ---
> >  Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml | 3 +++
> >  1 file changed, 3 insertions(+)
> > 
> > diff --git a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
> > index dcc60562c585..a12eba900895 100644
> > --- a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
> > +++ b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
> > @@ -24,6 +24,7 @@ properties:
> >    compatible:
> >      items:
> >        - enum:
> > +          - qcom,camano-dwc3
> >            - qcom,eliza-dwc3
> >            - qcom,glymur-dwc3
> >            - qcom,glymur-dwc3-mp
> > @@ -364,6 +365,7 @@ allOf:
> >          compatible:
> >            contains:
> >              enum:
> > +              - qcom,camano-dwc3
> >                - qcom,eliza-dwc3
> >                - qcom,milos-dwc3
> >                - qcom,nord-dwc3
> > @@ -550,6 +552,7 @@ allOf:
> >          compatible:
> >            contains:
> >              enum:
> > +              - qcom,camano-dwc3
> >                - qcom,glymur-dwc3
> 
> You have more instances with difference in interrupts?
> 
I'm not sure I get the question. If you mean other USB instances with
different interrupts (like the USB 2.0 only ones this block was
relaxed for), then no, Camano only has the one controller. It's a
USB 3 capable one, the Nord CE 4 just doesn't wire up the SS lanes,
so the board caps it at high-speed.

I put it here because its interrupts are the same as Milos: dwc_usb3,
pwr_event, dp_hs_phy_irq, dm_hs_phy_irq and ss_phy_irq. Downstream
has no hs_phy_irq for it, so the sm8550 block didn't fit.

> Best regards,
> Krzysztof
> 
Best Regards,
Aditya Choudhury
