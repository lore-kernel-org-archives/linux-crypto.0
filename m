Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970779;
	b=DoCHmKEzNSJU6smbCGLBuy6UWigtkoINL/6RWQ6AtYJZdlXvMNf6DziCYgWF4nDOruGU
	 SbJki8xcFLDEzgncUzh5OJN6gvi4tVZdIVk3Cm1KkGJ2CXePCf4nn8HefwzGpN0lMcZ4V
	 dAYXWxvQriyLS7hPF5iD/gb3TyQQAL4cCLRxAg8/h12K1pLO3x3xLst2PPe2Gqzu8/tnA
	 NW60ROJlqOcoOLiK41bSJerHwiPTl4lV8SHZ0hDi/9F+IUJg9NlWtRBtFmf/ToNou+msu
	 CUokRlaaHW+OHxT6Uo92ARwYXB1p+mXCxgT2Z+gxznOxs7Lha1WPIxPoracbDoupXqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970779;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=C6eJcju7Qgi2F1GCnwfwVO3mMAwycwdhQq0jc0IuPQ8=;
	b=Wx4jkjgh2p9y7d+S+q4AEz6JdTMVKGftvyGRNWj+dOJuES0TMJCa7xd6diOj3ZYKzbFN
	 J96m3Dg3vpUhG8N3xrf0im4tT9xXkAAPLEx42CWrlIcPZw6J7e8hyVl8zw0TL+W7gk/3h
	 kC+/F8hE716JOzL6bNEoYO2glRfdRxbnze2AXrHkglK0ek1iegLcCBTVDR6LAtL+JNAFl
	 1XpOr4cG3axhSHHHPhUlkIgwA10axYXsSHJ/x50u9rckjHTlQ52kiJtyd+OBjHHfJaLRw
	 qIwPd2g9pdpfscPvHmENV/xpCDL2l/8XCuVVvn2HT+OYamqFNVjJ7e9YhLj+WIF8F3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=gBcqj3Gd;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4554606A680;
	Fri, 11 Dec 2026 06:32:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4554606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=gBcqj3Gd
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 532B640E0232;
	Fri, 11 Dec 2026 06:32:56 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id vMWVC2YYGSh2; Fri, 11 Dec 2026 06:32:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796970773; bh=C6eJcju7Qgi2F1GCnwfwVO3mMAwycwdhQq0jc0IuPQ8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=gBcqj3Gdj4rF6DgaPUger0XPxptz5uRClWW+NBt1co7qIx382LOLKPyuhpmNJOTBo
	 8/GxG3AmR/DZ4saOBCxej9lnIpbU0K1Sk+mfKWR3MaHgKpUCLRhyJPDGTvwiSliB1i
	 9H93ovxDRNdGwqcIVliK8y029zoEdRwCnqEh7P9onh3VHHQBPEYRQQ3QRvAMKodTqM
	 8XmEbSplA7CshuSzcV/kyvlHvzBX43sgH2ybyBdajckHM61k0MOlEBsOxxJmCa50JR
	 Ir3Si/He+p9Rqu7N8g6Srym43KXAmkp9DCtCLfvPO7tNH+Y5oYirxjM93XDkRXLXgK
	 8vfOJe4p8k9U/VuQQJfU6zQ3z7NSXpCtSwVzWwwkwQYysJQ2gYAcydoc/jsdfxILj8
	 ePZ1qAfjI2IPuOML5qw3JmlZvVFCj/rUZg1F9xyarRByadoSr5e54j0SUlX5FtjE6k
	 RQfD7MY+DECKPBpmgFZH9YCXZQ7OR03atL/d0ddzjIcEn8SkJgDiBAqAaz5tT/us6X
	 R/rpR2oiXVyRB6qDN/KqcF8Ql5j0QHhceuXSkgGZKyBkdtiyEwf04Eyv0jeha/HyWw
	 yplw1+/sjLMjucRvLw3nGYUtYftGRpS+qkrzfwuWYkV9oIdNSQe1LKOZOm8I9f/RuN
	 f4+VmtTfUUset+b2JcagTPDg=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 4260640E00B8;
	Fri, 11 Dec 2026 06:32:30 +0000 (UTC)
Date: Thu, 10 Dec 2026 22:32:27 -0800
From: Borislav Petkov <bp@alien8.de>
To: Saurabh Singh Sengar <ssengar@linux.microsoft.com>
Cc: Eric Biggers <ebiggers@kernel.org>, Ard Biesheuvel <ardb@kernel.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	linux-crypto@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Luis Chamberlain <mcgrof@kernel.org>,
	Petr Pavlu <petr.pavlu@suse.com>,
	Daniel Gomez <da.gomez@kernel.org>,
	Sami Tolvanen <samitolvanen@google.com>,
	Aaron Tomlin <atomlin@atomlin.com>, linux-modules@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Mark Rutland <mark.rutland@arm.com>, linux-kernel@vger.kernel.org,
	ssengar@microsoft.com, srivatsa@csail.mit.edu,
	jloeser@linux.microsoft.com
Subject: Re: [RFC PATCH] lib/crypto, lib/crc: Select optimized code before
 SMP bringup on x86
Message-ID: <20261211063227.GFaxuY-0d3nbJ5VO5r@fat_crate.local>
References: <20261210163806.1246348-2-ssengar@linux.microsoft.com>
 <20261210205228.GCaxsRDNMBTiH0nrga@fat_crate.local>
 <20261210230426.GB1957487@google.com>
 <20261210232437.GDaxs0teJz2rz796Yc@fat_crate.local>
 <axt+nTj2GWI49arU@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <axt+nTj2GWI49arU@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>

On Thu, Dec 10, 2026 at 08:39:57PM -0800, Saurabh Singh Sengar wrote:
> Thanks everyone for the feedback. I'll drop this approach.
> 
> Ard, if you post your cpu_features_enabled() work, or convert the
> x86 glue along those lines, I'm happy to test it on a 640-vCPU
> Hyper-V guest and report the boot time impact.

I'm still unclear on what we're even optimizing here: a big fat guest which
runs all crypto libraries? Or an allmodconfig? Or what is the use case here
we're wasting energy on?

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
