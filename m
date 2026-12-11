Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021034;
	b=XxwMGIIysM++AW23RsB89ej4cyaDOQk8j6vwPf1ThgK1KTFi+uidM/xCaqgMeu30kLtP
	 vwWliKcpz9vYdJmgHAmbH3EwoddAWeXyLcOHKIn7PbfHIJY0+gAva+AnvPsXWhFXpktGH
	 hoCcEvHX91mC/PxsB+2LY5Q3whXibtZ4u04LuyONbSVL3CeO7ay+eMoG7OmVa8IfA9ilJ
	 fTfNIM3O36Xpl87gxnEXIXiF5ERdwiYxJZv1W4+NOl8j1n0ad3swzXWamDdnmfoVKFZvB
	 rW8EkhFjyoZVPYumELqBhAM9lJz5vwIvGlKaSMEraII0VvB4AP0cppRJxItXb2Cns2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=R1rlzwVH9upI1ef5TfvF2dGzITthRHNFHD8EXWclg1E=;
	b=UYkBLnfjWAwV51QKN3yD8W1b7kaKbdqfA32CGhCmD9JlitY64kYjkMv3CyNnXvIGYInE
	 slXJmpC2SDfP5W4KFDc1jPssr1yrstOX8L5duoGr75KyoOD2lJhSpGWNsTIClKDfvs+ZZ
	 odJoT/sbsYK6dXbnT5VT+eFj/fDJkuUPsHm0MCvwydH9RYUAusiPXGS/YObLFLFPURWW3
	 mIaUs8oZ52aUs6Ft6jUs3M2wpPBwH4mJvXWQt0yOdEGxb72dU7g9OxBopSA7WMAzJTTxM
	 Zr5r7QD3T0KY20ewNoqmbDizzYFXku5vig/bNaUnHjlhhTrjsnLqfkQjwQqARmUKBXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=elmk0JKJ;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9571606A32F
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 20:30:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9571606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=elmk0JKJ
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-536c8f958d7so9137241cf.1
        for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 12:30:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797021033; x=1797625833; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R1rlzwVH9upI1ef5TfvF2dGzITthRHNFHD8EXWclg1E=;
        b=elmk0JKJgi5+UvgDnTrrNtc9BfQUq+aFkRgO157rE09wHA5hc1T2ECj/xQWlqePn2w
         SmyZ2HUDcG3yAC4eLageuAAEU3PEv6gwY2tYuVX0zX9st+qZMpPIzjmMyBQgMTPolswQ
         /E3KpMV7MTyd+zZjhVpmGkacHruoTK3qVBRY4WOT+a/HEeNi4jGiQss2Hizh9kP3F4mj
         hKWqi5h0iQXl1OBUNOQ4QW7it249VWO0SSo87/wDJ0+0Mugz0FqPVpsfTc91noCYWQef
         C6xVelzYpm6I7XIfOneBV7WzB5TyQEKJlWNrzsStPnxCG93zhbWWoN7/nLXBdXqYBefJ
         USxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797021033; x=1797625833;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R1rlzwVH9upI1ef5TfvF2dGzITthRHNFHD8EXWclg1E=;
        b=HXVqp3zACl/Vv5MT/Ro/vA13zYPh4swwDbx6KGlmQx3XcLVoiPapEE94usYBqND2Ue
         yp7W8/OdHuAK6qSvLr9g671nZh6tSQV5HEUXcD0+9Ow00HxM7GYAzaYLti3ThxDeFWNF
         u9NmKdP586V3+2SWfo5I0aAHH8ScIDV4b3iZn2nVpj6fXR0M+ffKROziCO1CnwUJU9QZ
         MMm0FBLgxCHhC2qf/kHKcdlVttepf6czwc+nDFDU/7EBBBGbwcHG9Zxq4fkZnsmIgJ+R
         53Zm2q6dRgsdKpWAMIGabfBh4AwiPddpg3CUjGLgA1DFkTXKl9uukHU7LsVBBYK0VpIW
         OSeQ==
X-Forwarded-Encrypted: i=1; AL+hErFtvKuB7gnWTyf9VQTHUiovkzWU/IVasKPOwDQUjZBVCBnjKok4GTzYR2YSUhFZIsTEkuPqjbvW9tQhET8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8wYc2L+U3N0tDbTzBnrD0JXc9UwgVfCiEBQQM8AXitJxVB6Cd0
	M+EnKbYyyyVcWToysBYX291M04JmpcyYjGLzimpad8aCcJLXaF5iIO/AUNEK5Wrt5Ic=
X-Gm-Gg: AZFdTZfAdCLY52Y8QQjGpN1S6TJHnwM6zxuT7Qv2MPWukJLbjDnQD3h6SYegXBmS7Z8
	vug3kXISaB3jhZXwXoyNNQgl/XobybO/Y7w1qGxcu8AEqS1r7a6LFfnzGz0IPCsXGfiiEEYdFAb
	/9XyRLig3yirfifhXw6R/vGrBe070rba1Qbzsgj5QXHPdXLoMvGeq6VIVS1gerEqzZzO2kAOb5n
	Eg+t1fsBxmPazAXGsaH87HL+CXprkEG7rqMSrK2hgp3hinq8hGSZkzDMJn2ltMj65lN2DiONMdi
	q6YPMrWfT2U3lJbAKWio77kGLkJT4WgYhKe+GoOtgdFSUWchAOBTM3KSraq+8N2Nvzhqr5IWgfO
	c2Cui+kKfjeDEnBwLrPROI0NlpPR8Eecr2Pq1LAusGGdjmCCeuTJuxPc8joRzN1dx7ZJFOVY1dP
	qJ6zp+rDa/xadoKQSq7BvGFA7FBx6ziMloboHaYYWQk6mti1oDqD0jJcQSOtZO7KDDqbjy/L4+2
	nT4vSvnkS9czyWWXoH4ounLRdCf7pwM3VsdYxWB9TvpNVoBJLxCD+KyT3O9BSY0DzLZd0EDMe52
	ZbleKttSeMB41GJmyiN8WHZCqyTMNOjKpk2nh2vMRQacbj1mhV1zseXbEfmZSrwgEBKQU1eOlzw
	/gLWguVuiDy46cq0CS8e4AZvRBDSu1Vc=
X-Received: by 2002:ac8:5d01:0:b0:536:71ce:5d53 with SMTP id d75a77b69052e-55e990b415amr68258491cf.15.1797021032490;
        Fri, 11 Dec 2026 12:30:32 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f1819dsm29376256d6.42.2026.12.11.12.30.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 12:30:31 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xc7GB-0000000DbLX-1ZNw;
	Fri, 11 Dec 2026 16:30:31 -0400
Date: Fri, 11 Dec 2026 16:30:31 -0400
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
Subject: Re: [PATCH kernel 4/4] crypto/ccp/tio: Move the SEV-TIO host TSM to
 drivers/attestation/amd/host as a module
Message-ID: <20261211203031.GJ2497031@ziepe.ca>
References: <20261211103813.3880585-1-aik@amd.com>
 <20261211103813.3880585-5-aik@amd.com>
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
In-Reply-To: <20261211103813.3880585-5-aik@amd.com>

On Fri, Dec 11, 2026 at 09:38:13PM +1100, Alexey Kardashevskiy wrote:
> Move the SEV-TIO host TSM sources (sev-dev-tio.c, sev-dev-tsm.c and their
> headers) out of crypto/ccp to drivers/attestation/amd/host/ and build them
> as a separate module, sev-tio-host, instead of linking the objects into
> ccp. ccp does not know about the TSM anymore.
> 
> The module calls what ccp exports: sev_do_cmd(), snp_alloc_firmware_page(),
> snp_free_firmware_page() and sev_get_device() which is exported now.
> SEV-TIO commands start with the length of the command buffer, ccp uses it
> so it does not have to know the structure of every command.
> 
> sev_tio_host_init() and sev_tio_host_uninit() are exported by the module,
> KVM calls them as before. The module also tries to create the TSM device
> when it is loaded, and destroys it when it is unloaded. The state of the
> host TSM is the driver data of the TSM device, the module finds it there,
> it does not keep it in a global.

The module init/exit functions seem really weird, can this exist
independently of KVM or not? If we have to wait for kvm then kvm
should be the only one to init. If we don't then kvm shouldn't be
involved..

I think this series is a decent step forward toward establishing some
modularity here.

Jason
