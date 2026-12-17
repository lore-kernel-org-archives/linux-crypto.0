Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502096;
	b=uLAEMjZDzx4xWAu58d5SDtNpvCj6cq5Suo0pU0T2d5fxjTzuyfhxorIugQdTdkn0xcWk
	 4k6ctCvKYwQq/nFUQPKM1v49DRH7znwk5oars+rSOqb51mu0yudk88yO8FjtyyQn09JyC
	 GWttl9+mfq7Xe2Js6kPr4da1lEpZHsgeiw8L0gsdd36yON9HlKauWmRBeJATK6BBhhPRt
	 aK2uDaJwODFa80WJ0K3XvjeEIFKtOtbK9+mylcR8uxh/aOiRQ/ai36zMycuslhv02ODiM
	 D3U3REaKqe6Wj4GR+Xs5U3SJ7F8zjMUtC3f0GMNYG69ZdL07WYyXboz6xg1q3CEyhBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
	b=K9qie56/bTg12euIEqWWfFUX/VaH6Yq9owFNr8NzGBVO4zwkTUzzCE69MiFSVYu2W5Ka
	 dIZgLYeWGKRAC0i253Ca+Tm1k17XFP9DdiIsasPg8vWlmVNVMkpDrxbImyLrDWOrWxyso
	 GysiLt1kcd/SYk5LAGLuvmzLTGx+HsGjCmzpcwKLMvmnA1VWHqH+BTT9OaT5cc8WYVdAQ
	 AEbh5IKhF4CyhGmVS2k6GU/UkvFZ2S+XZs2jNiPiOaZnc9JbFV4Gqa5yZBaZj/yuFxuSj
	 QzExRtH4eqLG2YAMkwA0J78Fe4kP+OP52Yac/cFk2sGPpi8vR5e+Wbq2BG61MAk3ZFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLlYOZ3b;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95C71606A32E
	for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 10:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95C71606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLlYOZ3b
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so275070f8f.0
        for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 02:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797502095; x=1798106895; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
        b=dLlYOZ3b6mtkqsXBM5CNXU8CV9W4EfkRq3JZrlxcYvELe3ZojgWQx2vi/r/dFxRSoe
         4q6f7QuzGdkEU+8c/dzxWDssIM+3r75yhe2FsqegJKJw7B8RUnI3TIW0/Udg+ILmkZzD
         ulGt57NrAdZm7+stAg3yG5St3OuH4i2f4MTk2Epi1vvIN6MRv3G+1L6w0sQjn0FHA1pw
         siVLt4wwjWWpvMsiC0NCZjubI+b+R7RTwI2RBDKeVK0FA0pGi4SUnjH1J45vgEWpmeFZ
         cX/vihYe/K7sCeDQljhaWtGJO/3JHYgykZ93hAn6hwq3ylcplK+uYSfmuZEidijS4Ba1
         EZbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502095; x=1798106895;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
        b=HbbGp/XlJbY9+BzkHvZ9Loogs7UfgNrvdnKqk1a/0nA/NNb3LX2mBGsvaXug19mf9X
         f3exMFnjNUOn0F5D/2kvZiNC1SiMjlCA5JU2z5sVm7g2ig6P8wfYOCo7OuvzU1UuFt9A
         xV0Gdz+kII0UIqiMXLedR+6MYO3b3tedGjiMOrXDxGJbpv/SOjpc9k7lBSMoWg+0Stzr
         HBCKOCUv1ISs6iIuqxl/20bZKhjBKfVbphyHlfi63sm66N/0oL8+rphUfyOpbSG+X5BK
         +UwaYrxnq1EF3acBBoi4Rq+8CgaExjAOjR9wEaiTVXwcfjc3ZAZx6ChZC4Err2nqY/wE
         bdNg==
X-Forwarded-Encrypted: i=1; AL+hErHQOFU0g1KEaQwmDSSpmoSe3kpQSyXRx9g29kLa0kg64ZJJFbYZ9f8Zo4kdOBOzY1TK/bqoI1SvFdAfnv0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGj8Alt3S3uRyhHY2Z1GgDNIadf6STGPkqUpSJAwR3o18E4zUd7
	DjTRycYj5TCL+vk2EgkNquLH4jpftuLGoUlJ46PLP2MdcqXlrWJVhYb6
X-Gm-Gg: AZFdTZchttOnIK+SIssraQ7kyQyk5J1z3LV53GvGDiSW9dwjJBhjVVjE5S03+vg0OxU
	fiCxXwt8jSGfFrGYILyDXEUfe+S5241LNvB+2ZvF2Zi74piXC1J6O3DWqwP5+xJ0gfOKbXGbOvm
	otnFMC6INaOWs5++UgCKkWErAXpul1NzaiQUzVLt86m596NbksywW2ae4zxYzEtDIrsKehbutaC
	VGu88f1tBF0YsqFnz5NgH50CWrJW+mcwrVQ3FQuhUER56cNKkhACfUe3vfl7syeNAC7XKJs6SyO
	NRCYdslr7sstp9oCqHpERSlDaoNOZimyhPlEUzVrmX8zsgb94zZYgTnI8yazsI0WchP+Cn3MPzW
	SGdLVuoVrib+Mps0Goi/fEWetrcK+mTx/YaREc9BKM7Cq06UqA1ubk5Zs7xZJQ2u9EePGEPJBUl
	9qMkC+yxZQOs+KzrogLxz34zaJ3cm6vCXfC4y0fkJ6EZMIViJ0NC5ZkQmN18JW6KOsEkG6Nz27H
	BX9cMa+WS2w4DGyOcYFRa865rs/bmwqkMQ7kPZT7sdLycq+1Z8BVJRUx2HVSXNoQvDXcGUNpsA2
	gczVvgWLpiSIB1BVXeEd3JFquqCJZ9oaDKQWiju6QfJILSeASh3ZHghzB2Mw1ZP24MZ+T4d8Y+I
	YFVM4Sy/NLchWNeu7OZSaZbH5KIftg9LGWnvC2y3mFuBAB+LWwHYrBADQQwmA0W8180MYWy+yha
	nyYERWQwL6/cGgug==
X-Received: by 2002:adf:e007:0:20b0:4a7:1428:13dd with SMTP id ffacd0b85a97d-4ec1ecd5f7emr1695616f8f.21.1797502094781;
        Thu, 17 Dec 2026 02:08:14 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecb42d4648sm254441f8f.48.2026.12.17.02.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:08:14 -0800 (PST)
Date: Thu, 17 Dec 2026 13:08:10 +0300
From: Dan Carpenter <error27@gmail.com>
To: Richard Cheng <icheng@nvidia.com>
Cc: bhelgaas@google.com, dave@stgolabs.net, jic23@kernel.org,
	dave.jiang@intel.com, alison.schofield@intel.com,
	vishal.l.verma@intel.com, djbw@kernel.org,
	karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
	ogabbay@kernel.org, yangxingui@huawei.com,
	James.Bottomley@hansenpartnership.com, mkp@kernel.org,
	jeff.hugo@oss.qualcomm.com, iweiny@kernel.org, ming.li@zohomail.com,
	carl.vanderlip@oss.qualcomm.com, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
	mhi@lists.linux.dev, linux-crypto@vger.kernel.org,
	qat-linux@intel.com, dmaengine@vger.kernel.org,
	linux-media@vger.kernel.org, netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org, linux-wireless@vger.kernel.org,
	linux-nvme@lists.infradead.org, linux-scsi@vger.kernel.org,
	linux-staging@lists.linux.dev, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, intel-xe@lists.freedesktop.org,
	newtonl@nvidia.com, kristinc@nvidia.com, kaihengf@nvidia.com,
	kobak@nvidia.com
Subject: Re: [PATCH v4 2/7] PCI: Propagate state restoration failures through
 function reset
Message-ID: <ayO0ilvHXE2GxnY9@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-3-icheng@nvidia.com>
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
In-Reply-To: <20261217091617.24097-3-icheng@nvidia.com>

On Thu, Dec 17, 2026 at 05:16:12PM +0800, Richard Cheng wrote:
> A successful reset does not guarantee successful state restoration.
> Currently, PCI function reset interfaces return only the reset result
> and may report success even when state restoration fails.
> 
> Return the restoration error if the reset succeeded.
> Preserve reset error even both operation fail.

It's unclear what the motivation is for this.  Is this part of an
incoming feature or does it fix a bug for users or is it just a
correctness issue that doesn't have a known effect for runtime?

I'm all in favour of correctness fixes, but the commit message
should be a bit more clear.

regards,
dan carpenter

