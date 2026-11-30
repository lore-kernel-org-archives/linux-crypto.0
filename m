Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.216.61.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026810;
	b=X+3Z6WuUd+GdEzQqBvAdCybaHJHdE04QqTgvXVjTN2+MHfD/IvmvL0sDdn1TtZc4APlR
	 aGowL+CToqHcrLhC9l9ezFJ2gza3f17v0KlrP3QeKnhY639l1QlWTs/RWBD+HTZRs549P
	 OK/WXDD7VXnR/vtydGOWAulg5VlY8ZjQWJBl3Rytas8gh3rJSo9p3jz0fjuN+jhGmlG0v
	 YVklwVpWaThNhh6TYvx5yFF+H2Ze8/YWr040wtd2AbkuzEbBZBf1CNFE/P6phuGfglI/F
	 6DcQlOSgpL8ykHi7+l/897u1FEx837NK0M1dS8mv4ckz3PkxBWPgqiqNzMEQtM67PKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026810;
	h=DMARC-Filter:Received-SPF:Received:From:To:Cc:Subject:
	 X-TERRACE-DUMMYSUBJECT:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-TERRACE-SPAMMARK:
	 X-TERRACE-SUPERWHITEIP:X-TERRACE-SID:X-TERRACE-CLASSID;
	bh=5D+H6y3ud+57PYcN5gUqt1ccZmUM9Q78uTOnQs/3vys=;
	b=MiB0S4iZXDcw3kgEBaM4+g8pdIEhjYhVcPhf42JggMKV10NBH+139880ZPvzYWBk2/zj
	 Y+72IoWf1k0Nfsvy2u0p6+jIppKOzGZVVmrxhDYBTi4UtHvhq0gOcUTgUk6j1EC/BAwH0
	 DKghGyzN8v5qIs96wEsMePxTh/8sHSGMtXIrupZPMkxZGvtxxJ/mov7p+Xq/fHl5KYLUH
	 UOZ5rYTVX86CV06kP0DMPIVrsn78ZiFqsCYWLZXrdPRDlAYT5vgx8GVfGOW8zZv9dD2qw
	 Di8jHOETbqbapCS0HB7URCXpE3kTIhHwKX6FFzISdQ+CaNoCcXhBKA73WgAjPJTzFzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pribit.com;
	spf=pass smtp.mailfrom=pribit.com;
	arc=none smtp.remote-ip=35.216.61.236
Received: from prod-dose-smtp-1.daouoffice.com (prod-dose-smtp-1.daouoffice.com [35.216.61.236])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 892F9606A31C;
	Mon, 30 Nov 2026 08:20:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 892F9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pribit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pribit.com
Received-SPF: SoftFail 
	client-ip="106.245.249.210" envelope-from="his1415@pribit.com" 
Received: from [106.245.249.210] ([106.245.249.210]) 
          by prod-dose-smtp-1.daouoffice.com ([10.37.10.8]) 
          with ESMTP id 1796026723.804631.139660940445248.prod-dose-smtp-1
          for <>; 
          Mon, 30 Nov 2026 17:18:43 +0900 (KST) 
From: Hong In-su <his1415@pribit.com>
To: antony@phenome.org
Cc: steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	sd@queasysnail.net,
	andrew+netdev@lunn.ch,
	csh0052@gmail.com,
	oss-drivers@corigine.com,
	linux-crypto@vger.kernel.org,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	his1415@pribit.com
Subject: Re: [PATCH ipsec-next v4 0/4] xfrm: add ARIA CBC, CTR and GCM support
X-TERRACE-DUMMYSUBJECT: Terrace Spam system                                  *
Date: Mon, 30 Nov 2026 08:18:43 +0000
Message-ID: <20261130081843.48485-1-his1415@pribit.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <aw0p2zjsQtSZeCyG@bern>
References: <aw0p2zjsQtSZeCyG@bern>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TERRACE-SPAMMARK: NO       (SR:12.29)                     
  (by Terrace)                                                  
X-TERRACE-SUPERWHITEIP: pribit_com_packetgoOS
X-TERRACE-SID: 1796026723.804631.139660940445248.prod-dose-smtp-1
X-TERRACE-CLASSID: Terrace Spam system                                      

Hi Antony,

Thanks for your questions.

ARIA is not supported by upstream strongSwan. The tests were
performed using a locally modified version of strongSwan.
I should have made this clear in the cover letter.

We use ARIA in VPN products developed for the Korean market,
where there is a practical need for ARIA support.

There are currently no IANA-assigned IKEv2 transform IDs for
ARIA. Our implementation uses locally defined transform IDs,
and interoperability with standard IKEv2 implementations
has not been tested.

The motivation for this series is to allow the existing
ARIA implementations in the Linux crypto API to be used
through XFRM without maintaining local kernel patches.

The proposed XFRM changes are independent of IKEv2 transform
ID assignments and can also be used with manually configured SAs.

As a VPN software developer, my current work is focused on
implementation rather than protocol standardization.
I am not currently in a position to pursue IETF standardization
or IANA code point assignments for ARIA.

Thanks,
Hong In-su


