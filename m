Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020812;
	b=djRUeF6DKz8awrQnezOHcqTPxeqQoYQA4bKdxEPSlhuGV2v0llDbm+ivGlV2Y5mYe4hb
	 9BPJuyFzPsgri6c5GZODh34X0pg27PBQ+CmMt/yDFoig57I09vPMt5GISNHVi+VD1hDmp
	 WueKFDBqjIhys6A1jeVD43n6fJmoNxAxcfyxQ7bNDCWP8g5YcL474T96tRJUjimGFNtgh
	 LwJHirpo3XLi1+qdZStI99U3TW90S3ggFgmqGY0FbwDuj34vv0mWPn7wVMqRzt1RIYVCH
	 gTc/SqVM2tmBHO6SOr2MxSW+2omMdj1HPL5uOxDdP6y/NF0DuRJzB49T0Tdb1ERA2iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=wbvgUxYqpvEKwB2lzAGpF+FtBRnJqraU3f6YICmGANg=;
	b=HS8oBIgJGR+Lf6u8uh3Sc7HGzmPE60ZLFw9GCgMi5mSYmXSq0OJ8Eur1LYYhRk4TwIKs
	 MsdLqTtSs7AtQwkXgossJe+lF+BrXkFO1Iz4vftsdRyiFuurVREfSfOIs7mf3lqEr+g57
	 QP1mZBYwtOdEaiIK3OtOUslSi4EALo2D0MSEDs0nY6bwRmxEZiAtGeIRuJrFAmy4yVKfl
	 BpQjtyqWEDOMFSf3QQyURNoivaecjsFIeXC2naRrPXNsAcnGsoVggM3AauuxPXCX8YGhI
	 jjZjeF7ox2IseA0ZmnD/GmxeBKfxD3hVFsT2lEa7SuC2nfIbIuxtVhvKYqToNmx9dKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=J4IrhxFV;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D717606A31D
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 20:26:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D717606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=J4IrhxFV
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-923b32790c6so14231946d6.3
        for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 12:26:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797020810; x=1797625610; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wbvgUxYqpvEKwB2lzAGpF+FtBRnJqraU3f6YICmGANg=;
        b=J4IrhxFVX3MAQYjDvngXvJZrvRp7ksfoigKmaB4j8RsCwqYiTkbMjb0SdMFoUrU2R0
         inPIEC1hP5F5uJO0tfzfC7HCl0iSMZnLOlKa+cAg60VM9VdnTG2ophY4Bq8wu6f9xncS
         OOPUQs4ZKFbWmCqEuQQ1nLWXGcGLWyfy9kbszuWppcQVyzyJYY9rIOCBqoO4PPagv5Ny
         hylGutp8vHqtcdIBeqvtslNM1DZir0s5RyPPFroacUK1upmThw8fcbjd2s9RKvjuOyms
         igULxWHb4uRaHTFo1ajtSmKv2+uWbgSm+OsBa48O8Y8z99QmFwwv5ENEv9hYBIMrHMW6
         tv5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797020810; x=1797625610;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wbvgUxYqpvEKwB2lzAGpF+FtBRnJqraU3f6YICmGANg=;
        b=dCJBxrAqX7yNaQLl7HndASjNy7PTcgODN2e0ymYM+REUO29GuRH5yiokUe4qvrzPdo
         k8wJBGlpcdKTASE2AoCcVxErPHpfqkzGzICrP/UVmZTexijzbmOoPpSvMZrLBYUfMon3
         3LDFPvFU3480Ng2XFy37NWC4YSPoZocaQ6lKM7pTEkyGJolrydbe+HcVD3a5NOr2iH8f
         KEi+oVw1v1u9BcsfScJC0ZZVWP7CfznVSBVz+hBKiB73HW5XMOasyqjD1y+fmeC8GB2D
         5lscJW3FqIUzxCBocDV5MqywVMWGwFJSQB/15zNTwVPVCrxrcafPM2STC5LEuc9YiUfF
         V65Q==
X-Forwarded-Encrypted: i=1; AL+hErHaeoC2/9r8V3jAb8ANx8m+Jsgp7k9PhfnPJutsR6VqvSE7WkzvRBc2fg8lS1Mnzq+9kn77RaWYYP8w/BM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8oTrnVW5VX5Wnx9xpRXtlg6XV2Deqqnhw7V75Dkzih9AhXjpIs
	vr6zxFe7RfzgoCWxiTcpE34+/LjQSthVqzuwKYBFnpXRwMusuGGveCjgw//lSbkV6O8=
X-Gm-Gg: AZFdTZfxKFEpieSp37mJATRQNHGQt8UpTJMiVn/1xant1B4/gqD3p1/oz8VzQwGvq0X
	PjPWYAqVmHyFwjzrKKl/fzgnSeABPWHdxcKAe6LKIUs8yzInzSN6r9MrUZUJYA0LibQFX5M538O
	DfJliVP7Y9XMgB5MZJTpmr29yjNVrcOUqN7lupPfa9UfsCJ6fqMSii+xTod5EGRHcA03tg5aMzC
	9kzhYLdcmj6vdYicNpfnY9/phgil2DxwKZfmeiAuDRjRFQlvHz3iOxam+0ygB93ZlvSQ9XkP9aN
	UR1hggdUgHP2+EBat4ULl0sjeZfyf3CxMVxOUsXcQqTBsGLQo7O0FOc+bONMJhUgl66PgqTgplI
	l+kELY43fjQ1ZqbjuuEQwsM5/ErAoc8/yvhZr+E1bmOfsIaTj4o8UmMsaTE7GIKj5wzDPKu1dmo
	VQjcjqkLSEwhrU/Yhh7qynlU2Q+azkvZ5k+eur5aESwWdyDlM1QMr+DVPgEvQ3rHzlfByXW2Y5H
	U8ibb+LaKdWUDLy/HWlSF2f2Mfk9T82KXFyrfLGGB4Bt6CjmFJqxE1XPAueL4BcYSd21BOELBdP
	EDqBpdDT8elNCL2ovzYzhuzR1P9TVLWXmmsx9R2yW4PC2q0MvIGidEhz4DZsAyQzY/s9Zgu53WI
	0UelT9ucE3pfsHK6j2x+LWMsV0kqTMR8=
X-Received: by 2002:a05:620a:3728:b0:93f:3e45:a419 with SMTP id af79cd13be357-94ae6df8774mr581946085a.38.1797020810428;
        Fri, 11 Dec 2026 12:26:50 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4be0fa1sm312803185a.14.2026.12.11.12.26.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 12:26:49 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xc7Cb-0000000Dasc-0yk1;
	Fri, 11 Dec 2026 16:26:49 -0400
Date: Fri, 11 Dec 2026 16:26:49 -0400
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
Subject: Re: [PATCH kernel 3/4] crypto/ccp/tio: Let KVM create and destroy
 the SEV-TIO host TSM
Message-ID: <20261211202649.GI2497031@ziepe.ca>
References: <20261211103813.3880585-1-aik@amd.com>
 <20261211103813.3880585-4-aik@amd.com>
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
In-Reply-To: <20261211103813.3880585-4-aik@amd.com>

On Fri, Dec 11, 2026 at 09:38:12PM +1100, Alexey Kardashevskiy wrote:
> ccp creates the TSM device from __sev_snp_init_locked() with sev_cmd_mutex
> held, so the TIO commands have to use __sev_do_cmd_locked() and the status
> page has to be allocated by a special path to avoid a deadlock in
> snp_reclaim_pages(). The TSM is also destroyed from sev_firmware_shutdown().
> 
> Make the creation and destruction an interface of the TSM code instead:
> sev_tio_host_init() and sev_tio_host_uninit(), called by KVM from
> sev_hardware_setup() once SEV-SNP is initialized and from
> sev_hardware_unsetup() before the PSP is shut down. They are called without
> sev_cmd_mutex held so the TIO commands use sev_do_cmd() and the status page
> comes from snp_alloc_firmware_page(), and the init/uninit calls are removed
> from sev-dev.c. sev_tio_host_init() does nothing if the TSM device exists
> already, and sev_tio_init() does not fail if TIO_INIT has been done already
> (it survives kvm_amd reloads).

We really should not be directly linking drivers together like this
with direct function calls cutting across all kinds of subsystems. It
is especially strange that arch kvm code is direct calling into the
tsm driver.

If PSP is offering a multi-functional command interface then it needs
to instantiate devices for its subfunctions, not just cross link
everything together with direct calls.

With some AI help, if we start from the Secure Processor driver, it
looks like it gets split up into about 14 different subsystems. That
seems a bit extreme, I'm surprised this has not been brought up before??

So, can you think about in moving toward that direction? Look at what
ARM did in drivers/firmware/smccc/, that might inspire something?

This seems to be gently moving in that direction as we get a cleaner
compartmentalization at least, so OK for now?

Jason
