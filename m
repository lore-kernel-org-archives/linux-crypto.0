Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829086;
	b=1eVQvZEFgS44lP/1A6v2zNCoy7xqHMoXGz1Xi/7bor5GCcoF8Hd/RtLLm7R2ze/+Uwsf
	 gNlmQNEID3JJAY03i1d98Jmw0OBVoGc3TEY/91LexwjM/qnltcHBocuqEOKSiu6OEVpiV
	 kg4r1ANRbjWUPIC07SyTS+CorezZV3FSiN05GH4JnZDVnoxq2duee/qM4KQYPkeTWrc6y
	 zn6gxSAlMjmLxy6PGmZiotlTssP7SG6amjACXQhQXQfuny9nRM2G51+aCN3jeVNqNtPaX
	 NILEJzRdBCdmqWoG5eGavTXEY+LuvWV4LlGp97VubGu4At/Wy4/nLsX9iFNplehPxwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HjYb+UqLrSH4oqkeJd26JIgw+luzvhgoQlnp2FYSVQQ=;
	b=cQfefqnmxpcrXmOdQHE/wSxJAe/Rz9/rGpCYdIavTr9zt1y0Z++igYZHkC+HmrYGcV6Z
	 qjGwOveCQesDK9sXmlrKgfxV7X5U8xE4DHhqYFaJ7pKlc9IR5MUSzIkHUC8PAkgIMa4Yp
	 K6fXunGrXT0kBbGlcF32jwJJxeKuEgYkjQq1ZKhStPHHnEIeYcTsrSytVB3JnbBmF21aH
	 yJxSWvVKqxC3RfA5M6bk8qMvPY2C43HtqYTLMl3F/Sb4ewZbdeYF50EjidY/ozH1CQfzv
	 53iyV5L2LBQ8NmnyIDcnZuB7tT6RnMIzsMbgErWLfdKqmv64o7vpb6RgoLyvlsgWy2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=R3cYDJg9;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6D79606A33A
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 04:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6D79606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=R3cYDJg9
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38ac0618b8fso880716eec.1
        for <linux-crypto@vger.kernel.org>; Sun, 20 Dec 2026 20:58:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797829085; x=1798433885; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HjYb+UqLrSH4oqkeJd26JIgw+luzvhgoQlnp2FYSVQQ=;
        b=R3cYDJg9knYkwhEqTlJbeLvn7f9XtaJAT06ww7iWyT09AV45/6/QSWo8jkmOo+Cw57
         NVQROwWLxwGjXgj6o9pXTxpQ+sK7rQKSpKJyaiTHvRY57xYN4AfJYiUgGfc6v1E+0aje
         +zIyXBxkS2EW22gsTTrxcJ9BHeIjHJafQL4ONaF9YHHH4xpo7XSjkpqZCHr1tzmtMfg1
         VXOG0hDe5VqQy6YDL4AYAAO3q1o12jlsORUhlKcPIqUtoG9EaHw/u0hU4M5609CvXURc
         dCbzPycRsGo1OdNYZ5PjwIZbmLVHVaNbH3YyNXRBpg8deEqzpd0B+qXtlMPN+jMvt7og
         HghA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797829085; x=1798433885;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HjYb+UqLrSH4oqkeJd26JIgw+luzvhgoQlnp2FYSVQQ=;
        b=oLVqkno9G01ipjQ6smfPRy+hLpzOyfxq9FT7YEIqTu49kW0blorIgVYBxlSP50bN7Z
         4WtWaIhSswhRwbvTN3Eg07AkVp9dUJeC3gR7m7jFnFFaf9fbY+mi/3vPYL1Qkij4ppK5
         CdNpPzxmVTdqFSWMHA60hKuV34z7khYjbkCBlKuZe5FtP9SvxIAmY/cjqyzVKQmVwRog
         +75wJ5nm7C07TGqwTw04D1EIDw2hbC+6HScfNcacyKAgEwGbAiZPITJxu4653idumyEf
         iTiehYC7bjGSe1Yo0wiR+o1InLTLXZf01HuO0l9KeVnaFDjEpTc7qVYwHyOjM5Yl5jKL
         Ee1A==
X-Forwarded-Encrypted: i=1; AL+hErEqeko+hIBfCYNC33RpluW1FrbBpV2YckPLAsifRgfPl+aHULbvOYfkrLBCBxE6hvKrefOBaU4G+6LXuLY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtzjS86R3AFPHhycYY3Fy3JFPWXXbiIApSl2GJex4ki/wVmCTE
	z5wR9VvVO9uy+Sas/zNmore7r7QJwjD0oWO4G90ByXX04w6Y8bVwE9jYgVZ/0AotS2s=
X-Gm-Gg: AZFdTZd2HgODO2SS8MoB/pEHg7yasp9DQzj2BI0iPrhedgkGjjca0lzX0wkoYD9rAmX
	7Rxg9KsUwrsHCvJJFVkGv1kN4xBwMWkkfTSGd4deuYjghauCfoMGI7ZW64JW2EBlY6/joxUNywP
	mXlIPBIonmF8nb2wOqIrWoCHn3cydS7LCDJa5wxX1N+oU/WDJXy4Icc5i1mcL/A49+t5clB5ELi
	shl/0KcDBg4NqIlyQoCKilSNIcB7gtBJYHAO7PgUkQcRYsxZRRxIqqoOFV05sK1tukbvvUFm7Da
	D/8oEij4KeWgk23Jc6vD2HmCRDfORP3W98LTEtCXdp1H4G5aauwtkqWrPXIHwlRgn3ePJsU8Z6n
	jLX3fvM4CA87cYI9LnRvz+qRCCH3Jae82ZTdinUISYkCxrJ+ZJoF2OhJ4k4MQLyMb6C/dvxGl1h
	Y56i3JE5ufyHj8acgYve8JBWzoouBbdnkJWmVqQ+/gkex+4LmOP5fO0RGm+z2vjq4/CNxgdJqVu
	kGlH9awA+ug0AHWhihlskv2X77EWPluvwkSetyPJgh1SdCMjJmPIlZl4C2f+xbNTkxrF6wkcFuG
	x9OccqiC7uDMprKciwwRomBw+NZZoCIAbXFBs5FCg1Q1oWvYnm1D
X-Received: by 2002:a05:7300:4354:b0:386:b0ea:327d with SMTP id 5a478bee46e88-38a9cfe6483mr8925559eec.5.1797829084620;
        Sun, 20 Dec 2026 20:58:04 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea2bcsm20812073eec.3.2026.12.20.20.58.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:58:03 -0800 (PST)
Date: Mon, 21 Dec 2026 10:28:01 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Aditya Choudhury <mail@inferno0230.in>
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
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wesley Cheng <quic_wcheng@quicinc.com>,
	Frank Li <Frank.Li@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
	linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
	linux-mmc@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v3 14/23] dt-bindings: cpufreq: qcom-hw: document Camano
 CPUFREQ Hardware
Message-ID: <ayix2UJqNtlvZtYL@vireshk-B250M-D3H>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-14-33971f121835@inferno0230.in>
 <ayipqeqQNUI4ANQJ@vireshk-B250M-D3H>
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
In-Reply-To: <ayipqeqQNUI4ANQJ@vireshk-B250M-D3H>

On 21-12-26, 09:53, Viresh Kumar wrote:
> On 18-12-26, 12:25, Aditya Choudhury wrote:
> > Document the CPUFREQ Hardware on the Camano SoC.
> > 
> > Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> > Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> > ---
> >  Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml | 2 ++
> >  1 file changed, 2 insertions(+)
> 
> Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

Ignore that.. Applied now. Thanks.

-- 
viresh
