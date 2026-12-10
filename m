Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796945109;
	b=Ha7xGIpLwKPKWaqr+7/AVIndhXk419V5ppupTawOMTNik8nZ29au/gtBzQYXe3F46Rh8
	 oOmDPfnES5Gfk+EJUUe/72QNO/zxkHRT8u/avoyEc7XXtlhf8VIO8Dso+8MNLyjq3WXak
	 0hrm8HrUDe1XjCw0bxyGLqmVV37NbZ7uJMok7ZV37Ujsz9kiE1re5zCAS9bdJUZjtH6TP
	 tffOo+66KTZEXACpcbXuQvhHOSo5bhSXaR1Ly4QLXqgLmHm1MqvrHXFfCE78ZdUZ5znLR
	 IwH/qG6SHAR587Wbrv82vXDgSQocoD0b3yPLKG2RscxACzwDqj6uPOyTjrxKvR/Yrjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796945109;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mwIoPeub3gLt7dgXOBmg50UWNtpeqljcbS3MQfTg78k=;
	b=HyLSMBYxTKfThjd1VFC0XuDQkzgWSo/6Zar76gOlON8rzs5zOHTmdq2OfEA6aUPKBE2J
	 AIvoGZD+BnkyZBg1EhcDOC7o/CeqHPGmueii+aclmoUd2uXMMKSnIeLrjfYTC3lmJ6IeE
	 wS9HqzXl/2O+FThdfNq6MhnuANbcO1SrCvPh1/NE9xUXQbQhM/gRDoxyvwrCNkjHr4O8d
	 vPKdHXnkHHHm+2kcoAigcv3qWVg13RnBPWQG46rz4v3bZEkGARexBB77xuO/H/IgVJLU8
	 rmyvNJjqSxAKmVJnftzwLrIo0y+fUD9fVFxhQxBkGPPzWCa7Z9HloYgEtMnj7t9VUoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=PO2VYApJ;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF220606A325;
	Thu, 10 Dec 2026 23:25:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF220606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=PO2VYApJ
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 4ADE140E0222;
	Thu, 10 Dec 2026 23:25:06 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id 1VNs8-687kBL; Thu, 10 Dec 2026 23:25:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796945103; bh=mwIoPeub3gLt7dgXOBmg50UWNtpeqljcbS3MQfTg78k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=PO2VYApJgtLA4aQVI+XmIMM2oxzk+IjtA7NFK8jxuIEnUnNsEbjUWQrCViNNUlt1+
	 kiEhVWa60de54+rZv0mDwKQthhyPry4Ez6a3f8CzXpmIdlzQId8d1MHKGOu3YaW6lK
	 K6mp/KDH+k3GMZH/c50fzirDsH+6mzDFKSth3uIvzSqxxJ5jZFhiaNDODL5ucRsFoF
	 etABBEp6eJnCx2WiX9StbtQu9jsPbfYya3kX4VY+CqgOXRtHRuWd1HraTKXQ6xLHlT
	 j+BCjQPpSKKONmC6v0WLDEgQ/AQU1UJYKIiFOCT9ptUx+2DVTeXEIEybncfxbfmiyt
	 58ejXlpWbg9OhBxiZAnWjq3iirmbkCQbPcpyFq7kHb9UqFUhAe98fJRvW8ro+ZEUsB
	 1dLViloRgMcQC8StyXOXEpeUPRwbsQEA2QJaSxv47JLD+4Uu8QmT2AGDiMTiiZzFBX
	 7ziYoXDgQX1ScohYWk2WKnDygVNsvPBLyPCPANEovftAc4NF4C3hJESL6BYwclf6Hw
	 lBQyseU4xTNwoHwnq15mtj1Y59YO8fYQu3fRNdNrsRRR3Xew8eVber3ficJ6sp5Y2K
	 DtohC7hJDRVxGMGerq+iUyPzhBHX3W2x58eOf0O3m0EWEi2ZXjrS+KtloOBLRuJSjX
	 zSY8Z8k0M3/0peF2snnTDoEY=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 40CD540E01D2;
	Thu, 10 Dec 2026 23:24:40 +0000 (UTC)
Date: Thu, 10 Dec 2026 15:24:37 -0800
From: Borislav Petkov <bp@alien8.de>
To: Eric Biggers <ebiggers@kernel.org>
Cc: Saurabh Sengar <ssengar@linux.microsoft.com>,
	Ard Biesheuvel <ardb@kernel.org>,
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
Message-ID: <20261210232437.GDaxs0teJz2rz796Yc@fat_crate.local>
References: <20261210163806.1246348-2-ssengar@linux.microsoft.com>
 <20261210205228.GCaxsRDNMBTiH0nrga@fat_crate.local>
 <20261210230426.GB1957487@google.com>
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
In-Reply-To: <20261210230426.GB1957487@google.com>

On Thu, Dec 10, 2026 at 11:04:26PM +0000, Eric Biggers wrote:
> Speeding up boot is valuable, even if it's only by a little bit (and
> mainly affecting systems with huge number of CPUs).

I don't mind at all when one is speeding up the boot, as long as it is not
a hack.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
