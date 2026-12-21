Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883317;
	b=U/A0gqDG3q7DveFJGHyLeKy1bvMmjMYOMQle+RnsifA8NE26stPVyJKK8wwT59mQ/Tlw
	 1uX3vd4DtH0NdooerQYM45TdoeUAYMY+PJdACyuJGnLQqXnUU8lBoSy+VKm3fo+/sgpjt
	 afDx+J3+XYZF/BwduQITqQ1be++yvgtpiucU14fuQjVIJ2KvrMGETfEYic01Woew/RNhD
	 eFXAm6fg4AJJ+AsUniuhX2LT8i/sfENYs7Jkqmz5qFO1aDk54GUS0je7OiWoy2QhOoRey
	 Nbb7hNsPiD4pIGnCNmZRq9dy623BGK/awke/y3Ny/OXQDQkZNGEFFSUKSbUmXj+0LQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=udg/01RnwSDlTZE+sa0qaTvZVjTyG2cJKqhQ8EMRYgk=;
	b=sZEPLy02t/8G+Az6Fl+NvvDNHaNAOwZEG4anHjM9jrpY7WzqUSwtiJTgXmRbJikAhoi/
	 0Z5j+bZxD12IlehOE3GQQ9RB1dIr42bHfJnYtNQDr43Tbwk3861manVMt8h0TowL+3VHX
	 tK8L+Tpr1NW14XwTcSlgxZisq+nDnVwg/zfIs/byNIkqSi0lUKPeE6JX9v4binSX58ggk
	 bAE5uLB0MJ6M425XwYbpbj+mrHiXRFCx0aSaRruckL12l1SQqCXLhjbabHLXTuAwC3Bu0
	 WBRAQcOt7jcb19vnB06Iyq4XNhcJw5Ko1xF5KxTpQFpo5hFSvvxJHmLLgjRQ2cQTzRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=gJtfVPfl;
	arc=none smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E60606A334
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 20:01:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6E60606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=gJtfVPfl
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-6820cdfc8dcso108530d50.1
        for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 12:01:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797883316; x=1798488116; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=udg/01RnwSDlTZE+sa0qaTvZVjTyG2cJKqhQ8EMRYgk=;
        b=gJtfVPflzsxzv6hGoaneeS86+zAmAoVIyXExKP69qNM7Dm5pPhW+vXATpG0lB15xco
         MWA8hqhtHx12vlTLoqpBUDeBSnGBvdzYAyTf5mF8iEWNoO4N79GcC2/7+bbTLG6Ygk+D
         VXyHdHxMmcRTAXDsbH3/qeu3LMG7IyoXpnuVzVsRWsitkowsvnScko3dRwBiTCzy8v/6
         xfBh8J2oGxGTLfqAnXK1Dio8KQzH/FYLp8c6lpgeB1Qa9WdIuT1RJYHiRBDjyoWfWzLW
         A47d2+PoJ0VQK22w8x5EHNtavEl17U3DxU1L0YPnsIqmTB6iGvRtDOP8BxGiRu6jMUPn
         HbRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797883316; x=1798488116;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=udg/01RnwSDlTZE+sa0qaTvZVjTyG2cJKqhQ8EMRYgk=;
        b=U2W4ahqdHvjlNsE7poWPiI7zZmOz0IpLUgrSKnYuZhbSdIgSB22pH1ddTOnqeUmyBP
         pl1v6O6sFLrL8kTiHnTJ3EWgPxEYEZb7tq4CaOe1bmsPF1WE0eYI73HqyK/CmU2twNqq
         deOnSFAdAZsTIthMrC2zMiYFzg5jBbHGgEROCqiuy3FrLz4ssIIELUD/tWx7W/yYnhIP
         eyxNMNrGYx2dRiEdzg5rCyMMnaPOkiKSEPBLwik0Z8GQ+FcOyuQyvlYbXSEkz7MA1s8T
         3ZR0KB1umtnI1TqUWs3La+P3otnjhiJQM6YgLr/BTk82mAWkZgbu0eHT+4P/sr23YHzr
         ueTQ==
X-Forwarded-Encrypted: i=1; AL+hErGC6jtNVGv6QI7innTIzV1ogWHlRPDjVVDJW6MGhRq+RdrvO9OgVJ+qBNqCdTACPrugo4jjo0guqWU6SoQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF31bGYlXKm3o+EAOnJgwj4LEFPDCuV66I6UEAebW0FO4gFNhbz
	AxmYlPqOc3mk7EhUlDfEEtIgC3H8QrakMLPGxut4irueV0VIuXj40ppYWAluEtmhL6lZbjlf2Rm
	cAXwT
X-Gm-Gg: AZFdTZcUywRp8ApdLvDLnKxerrXJy8XtIM0zL4kpTnYCnJvyGhOy7yiEKdMupny0Xj/
	vK87dIPXrtZEywwTe3L5NEWAC64f78ThpYIw0tTW9T46DvCLQo88r/AbsiAo7qROM2AvJnSD7Zq
	i635q3cNn/i6JQRIWnpdubcdkCpsHqp3PvJd++KbxoGDyDhYEEpkmXDOjkMjLhWXoGIC/YZHXu6
	lhxCCuXJSd9n3ofRcIPJYR1J1mRuCBFineGGl7i9Ng6H5P2XS1039j/qXRkRR7o1Y6eEsTmTiuX
	yg7aPPOWcG5q0s9MO4t3H3yysgYlfnpLRr5eYn8tLAvrihDglTCKdhgH/DkHGQuHtp69+xKM7pq
	q+DttfhPdJzJtVWFxhf6FLAx7TU0vNw+XCKZng9UjQskCvA6XYby+TNvWSFO9FtLLG2NhZil4e1
	nZCydE6G4QAvNCA5znP++WLTJkoLedVwZ6bE9akFeU/KGGL39g92iBi5EIUTCQxdU8dIA9pV9+4
	NV9BnrSFS+K1U9qyztLTIt5V/RIhMwmizX/scc9PCYONNtPsXHnJVVEz8QTNXGVhozt/AzGSkgh
	jArt3DA8fO/S5CJ0xKChIKG5yVuPyb2j5Jh5PMEQorzGVVZKyp9ye2X0cDWTuLkK1CuKuSMIZFN
	lFPlA2T9TEFH+3+rIq0Bq2b4ZZNOfWQc=
X-Received: by 2002:a05:690e:1386:b0:681:dc3c:2f24 with SMTP id 956f58d0204a3-681dc3c332cmr2826660d50.45.1797883315826;
        Mon, 21 Dec 2026 12:01:55 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a68193fsm70373201cf.24.2026.12.21.12.01.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 12:01:54 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xfjZx-00000001OsM-3mJi;
	Mon, 21 Dec 2026 16:01:53 -0400
Date: Mon, 21 Dec 2026 16:01:53 -0400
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
Message-ID: <20261221200153.GH134039@ziepe.ca>
References: <20261211103813.3880585-1-aik@amd.com>
 <20261211103813.3880585-5-aik@amd.com>
 <20261211203031.GJ2497031@ziepe.ca>
 <73832d0f-7da9-4135-960c-4a123ab134af@amd.com>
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
In-Reply-To: <73832d0f-7da9-4135-960c-4a123ab134af@amd.com>

On Mon, Dec 14, 2026 at 08:00:52PM +1100, Alexey Kardashevskiy wrote:
> On 12/12/26 07:30, Jason Gunthorpe wrote:
> > On Fri, Dec 11, 2026 at 09:38:13PM +1100, Alexey Kardashevskiy wrote:
> > > Move the SEV-TIO host TSM sources (sev-dev-tio.c, sev-dev-tsm.c and their
> > > headers) out of crypto/ccp to drivers/attestation/amd/host/ and build them
> > > as a separate module, sev-tio-host, instead of linking the objects into
> > > ccp. ccp does not know about the TSM anymore.
> > > 
> > > The module calls what ccp exports: sev_do_cmd(), snp_alloc_firmware_page(),
> > > snp_free_firmware_page() and sev_get_device() which is exported now.
> > > SEV-TIO commands start with the length of the command buffer, ccp uses it
> > > so it does not have to know the structure of every command.
> > > 
> > > sev_tio_host_init() and sev_tio_host_uninit() are exported by the module,
> > > KVM calls them as before. The module also tries to create the TSM device
> > > when it is loaded, and destroys it when it is unloaded. The state of the
> > > host TSM is the driver data of the TSM device, the module finds it there,
> > > it does not keep it in a global.
> > 
> > The module init/exit functions seem really weird, can this exist
> > independently of KVM or not? If we have to wait for kvm then kvm
> > should be the only one to init. If we don't then kvm shouldn't be
> > involved..
> 
> The module init/exit for the built-in KVM (which is allowed),
> otherwise not needed. I moved the setup calls to KVM to make the
> cross module calls simpler (like that now dropped
> __sev_do_cmd_locked).

You can't have built in kvm calling a function in a module, so this is
impossible.

> In general we do not init SNP in the PSP until KVM asks for it, and
> TIO is initialized by the same SNP_INIT_EX call. Which would not be
> really needed if we wanted baremetal IDE without SNP but this is
> what it is now.

So what happens if I want to do SPDM but I don't start KVM? I think
that's going to be the expected flow from the initrd?

It sounds backwards to me, you should have the shared cross-functional
SNP parts in their own stuff and TSM can init SNP, or KVM depending on
need.

Jason
