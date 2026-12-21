Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883387;
	b=Pjqiq5b5ZQay5kmib+TKNIPOyyJNLPHw3fZ3TmnYWGnIz/lvWTTzlKzR2z61bt/8qf9J
	 SVJR8J6f01Bgs905giswmLsDTyyAxWN3Mmciqeso0jP6stXQBWfz21iGqqPNYJJkIuvQD
	 NQ2njkH9Rx2SeDQSue1WFKHMNOH8EBThv86lWuu04e9+1/3zaMWAxHg0jtVFckIi4pWDF
	 3hFNWtGfNHLSvQqMwobY2++6pChzhOhKPt8MF/3o4opMHohz3bo0quBUPg8arYuQmetCN
	 y7sfxkSfR6uQtOzF0efYjWElW7Iwqdd4tzvZ/76Ks4Kd4LC7bgy36zrDWkZA4nI6AcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=uJzQUBX/Lh2Fl9geLkk+5QZgkYSZuxLiCFXLT2oBzG4=;
	b=Y2qSxzxjF+rAaPm+L6xRxOY04peBMTovs4lrPlNi0oaVtZJu3dlqX+oij27n38+eWeoz
	 i4kSoa+K2+Z8GnmXcTv+YvainFemkt3RgOBWI05DFVs11EqKs5VP8KZwHPPq+RNLHUJ2j
	 Q/5fatQJ3ZCuN8QkwUbFBD97fDnLJo2KDDy58HiCHDT88LbTVvv7xC658RHPlqsGM+sWC
	 UsXYnb7qM71M5IwG4H4Ny/PdFzxeyaR/AJe3d+hhQPJR0KLJdqKVNYS7+Bg0R2X2d96hi
	 XaQSNa4FS+I1sgQuTgIM8sY/M3aJtPlZ/8q09TNOGAzsd8we6NaK/PwYv94u0Y7iHaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=JvTWNAif;
	arc=none smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4339C606A334
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 20:03:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4339C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=JvTWNAif
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-681fe3918beso160723d50.3
        for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 12:03:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797883386; x=1798488186; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uJzQUBX/Lh2Fl9geLkk+5QZgkYSZuxLiCFXLT2oBzG4=;
        b=JvTWNAifemvSG6J+QsdhYmqlbeYpz8ns1VSfueugRnSod4Cz2AqpMjfM3a6MHseawi
         fwjUfsbgdRETIbf+1QqHpvJfIpj+87iKiLSdSIESvUZj+uSsFSpNi9MV1+ehs/2NAV7n
         56a9mrfpyOCBBn20EbTGJx6AWEC5INHmswhIPVB3AscD4Wbew8rBcbBm/ETHsSnIHbPR
         TMShBSFWhgTVeWGetN0ePASlcFatCIBMWYYT/rS5k3jHqkbWerZJrdNltZYDDJoLtOjZ
         SCE9ebEhyZxbng7hjopVYfuAbeEZlhPM9sbO3ZQg8iq3xn6W52ZaUehC5rtu/jrdgH0B
         jx5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797883386; x=1798488186;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uJzQUBX/Lh2Fl9geLkk+5QZgkYSZuxLiCFXLT2oBzG4=;
        b=1JtZncFx2QzjZDQAV71lnBkfbfeafvkHS3bPe7led+PYlR/j55pcyQd7K4s9WLIKY2
         K2MJDj5wNgklssFHcgNA1S/zJLesjHl/kv5HhxnnT6Uwu/P+mDqdoIgL4DCQ2oJVLeQ+
         fwIwd7cIP+SPgOmF1mhZJ3i1xypM3Vh4u1rOvUXlGnxx/fhh6OrLcK8XDbOdwUun47nZ
         HaVLuCqb7wjA8EWnBeiDlph3PT47OuAXIT26YWSR0jZNkKJek1UZ8bWflL3Y1t8CDgv8
         M2CjisvqR3o1ICmuN/9R+967BpXsZpyfg70s9wlVN+D6jDIV4DcF4GJ1Nci7Jy1tpa+U
         nW5w==
X-Forwarded-Encrypted: i=1; AL+hErGJCvPc5hSnATzjNWv/bSO1fikH8WG60nQWJyvd2VcmUsDZSbcP5FjiZYbCJmzWENf7MCFV0BcA7E6ZYdc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0rGL/+YPO7tl9nnzeU8vLrfBJvbL6Id84xWrhh+cgPGwObLG5
	zjK98pwz6wZWQ3GJwAP1oru/10L5IwSNvwauR+jIF2iLbsTkEHsHq5twcboQU1dJjOo=
X-Gm-Gg: AZFdTZds85TDbQMp/2TrnRto5ZX5QVJCg9usrkPWw0EuIuvhW7lBgdilRns0vF5FYOz
	GS9GivauT63MegHwSOw/yhx2+wqaNDTI65cYToAUbQbYXMPJo6dj7r/5CU3829mE5BSk7YX3BG1
	RaPf4VeDTE2zDKeDrWPCPNssKQUE16zgPw4jXJmBgonYFXbmaaXVCYadnbFHUFvrSyJ/zTnNo4K
	mZf+lEtkZN2SJfVIsqMKpMD/cuWTZJ+zCkEGCrj/RVZYvSWFl62Eg2C+etpYCA6DApjbQ6GULHO
	j5SDflmPd0uF76hPDbbimU7a7VE3W1lWlR1LEujXm/YsIJIZrYMVmvR47n7RTkxrIX28Aw24ufM
	9HlTLvlZXh4tsPM9c97LkjlGQ1Gdijs/ZlNEYMDPSnbiQRS/yM8gYxJY0oBRwpumTRoZ3iO0vlx
	ir/yaenPXl7JT/85KTAt+30+CnVLe5ykBwMRqs7LhNB2cmeXTcW9V7p1Dnf1i5GQX3PoVL3iDiE
	iXM5XXjmuOKErshm/1Xm3YP32uHZUQETnDsPzEvnxrKeto5JB/4hhz2ymV3HqEwB3qToSQLqasx
	c/C1irXU612oFFOKRthlf42UtCsWTO/7mBf5K4x2k9emK27aagChsoebQhVpDZrcFCcJ738aMrQ
	q7klMbsKvVhb6NsWzAr3i0B7K6rS6x/4=
X-Received: by 2002:a05:690e:4087:b0:681:fe9e:fd05 with SMTP id 956f58d0204a3-681fe9f01demr1129351d50.94.1797883385782;
        Mon, 21 Dec 2026 12:03:05 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951e01ce79csm632403585a.42.2026.12.21.12.03.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 12:03:05 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xfjb6-00000001PAk-2zxP;
	Mon, 21 Dec 2026 16:03:04 -0400
Date: Mon, 21 Dec 2026 16:03:04 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Alexey Kardashevskiy <aik@amd.com>
Cc: x86@kernel.org, linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
	linux-security-module@vger.kernel.org, linux-crypto@vger.kernel.org,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Lukas Wunner <lukas@wunner.de>, Jiri Pirko <jiri@resnulli.us>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Ashish Kalra <ashish.kalra@amd.com>,
	"Steven Rostedt (VMware)" <rostedt@goodmis.org>,
	Jonathan Corbet <corbet@lwn.net>, Jakub Kicinski <kuba@kernel.org>,
	Vincent Donnefort <vdonnefort@google.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Tycho Andersen (AMD)" <tycho@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Michael Roth <michael.roth@amd.com>,
	Liam Merwick <liam.merwick@oracle.com>,
	Pavan Kumar Paluri <papaluri@amd.com>,
	Joerg Roedel <jroedel@suse.de>,
	"Pratik R. Sampat" <prsampat@amd.com>, linux-coco@lists.linux.dev,
	Santosh Shukla <santosh.shukla@amd.com>,
	Scott Soule Cheloha <scott.cheloha@amd.com>,
	Ackerley Tng <ackerleytng@google.com>,
	Fuad Tabba <tabba@google.com>, Xu Yilun <yilun.xu@linux.intel.com>,
	aik@ozlabs.ru
Subject: Re: [PATCH kernel 1/4] crypto/ccp/tio: Keep the SEV-TIO host state
 in the TSM device driver data
Message-ID: <20261221200304.GI134039@ziepe.ca>
References: <20261211103813.3880585-1-aik@amd.com>
 <20261211103813.3880585-2-aik@amd.com>
 <20261211195432.GH2497031@ziepe.ca>
 <7b4ac8a7-141b-45f2-9a64-a30db6412f36@amd.com>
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
In-Reply-To: <7b4ac8a7-141b-45f2-9a64-a30db6412f36@amd.com>

On Mon, Dec 14, 2026 at 08:27:04PM +1100, Alexey Kardashevskiy wrote:
> On 12/12/26 06:54, Jason Gunthorpe wrote:
> > On Fri, Dec 11, 2026 at 09:38:10PM +1100, Alexey Kardashevskiy wrote:
> > > @@ -369,6 +391,13 @@ void sev_tsm_init_locked(struct sev_device *sev, void *tio_status_page)
> > >   	memcpy(t, tio_status_page, sizeof(*t));
> > > +	/*
> > > +	 * tsm_register() creates and exposes the TSM device, so it is not possible to have
> > > +	 * the driver data set before the device is visible. Until it is set, dsm_probe()
> > > +	 * refuses to connect devices.
> > > +	 */
> > > +	dev_set_drvdata(&tsmdev->dev, host);
> > 
> > That's because this is an anti-pattern for building a subsystem :\
> > 
> > The driver should own the memory that encloses the subsystems struct,
> > and everything should have a container_of relationship so this doesn't
> > end in troubles like this where the lifetimes don't make sense.
> 
> sev_tio_host_init calls drivers/virt/coco/tsm-core.c: tsm_register -> alloc_tsm_dev and the latter allocates struct tsm_dev so I cannot just embed tsm_dev into the AMD TIO's TSM device, hence this drvdata. We can shuffle these and, say, allocate the AMD TSM device and then pass it to tsm-core.c for setup [1].
> 
> The AI suggested embedding pci_tsm_ops into tio_host and then container_of() from tsm_dev::ops to tio_host which I liked even less.
> 
> > It is probably easier to fix that after this patch but <SIGH>
> 
> I can include [1] in respin of this, should I? thanks,

I think just leave it, I'm just remarking how things should eventually
look and why..

We need to make major edits to tsm, so for now lets just try to get
things closer to the right shape step by step.

Jason
