Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071050;
	b=woRSCVA5E7ldIaVk4sZ380pasBZtg9Cv5VU9Bvr38WC/ONwzpHapzCewgZMnW87spxch
	 iVXEsD8omlO1Q0YMCqCXNr/E3+TjtAs3B1OftqOdk53ev5zpw4idWsyfPDvctoM+kHWCN
	 0jMUCKlmVBXobg/HkS7lAUCPjh+KVwA6tu/ZJ9LDr6G844nCpOHrNuKnbHH7oaBgZqaYr
	 kjMykUs5lE+AqdTNT4SvAfMhH6wTvJ/ywmBEAa0MKxA82Uex1779ukSTAiC1cDdF8Gv7W
	 xC4s/Ucb+wsN9+LtVbI7kPJBgrc0par1rf+sdSNOUIln6yy6cB0RE6J2UolI2za2GQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=Uw2unNQbBT+SZShLya8eIH4BLS8eg2LHzag08DVCBvU=;
	b=qq8+VwlLWO8yu0kb7q1rPZrt7gg8wmZDVY9G+/Wzij6ZkKbWKApUT/Hz4WlvK+6SCFRb
	 JB6XXkLVbZixLvY4Ds1q6X7CC/1KfXN9+DNWu8hx+h5EmC0a/KQVHrN1jiazGDC0TtG5/
	 mKwxsXaqZuSe4ElEt9e//s1AKz8oR2cf1Dg3FD8OTU6QEYz+dvddNxNU9wqBj61sGio0G
	 8/kGtFMyvI7HZIJe6oABREyghOBWcn913OFdzPBPYfKtY3YFzjTXduQzjOY3oaM89CjW2
	 gogsrw+3XajzAAUOlehvnc6AUsTtggmGt+l2xVjJ8ZIY1qIvxrqup3Y2ZaOanLyB36w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b="PoS/RsBF";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB3D9606A329
	for <linux-crypto@vger.kernel.org>; Sat, 12 Dec 2026 10:24:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB3D9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=PoS/RsBF
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso1345278f8f.0
        for <linux-crypto@vger.kernel.org>; Sat, 12 Dec 2026 02:24:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797071048; x=1797675848; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Uw2unNQbBT+SZShLya8eIH4BLS8eg2LHzag08DVCBvU=;
        b=PoS/RsBFaeuB76vgZovdX+31wFTxwyq6eBIrtCz6L1SlAGTQYSzEPiYT9KrLnOzy2k
         yuFJ+d+n+JBoT+1YJFYUnUEqLTIBGzkFOC6m/omA28/vz4uozjljz6hr+VwkrZJj3rsY
         ZxfIRX/MLl6yhnGixJAoJm5Ja/exE9WPIFmtgeFNz5Zlh5c04NikQRg/SIvf0YI3zcDs
         Nudk7EmkZLsnF2oGnvj1rVT97HUuyo9vtPIfW2vQYN4aZXkAH4m/wAsLd8aypNHiAvXh
         Q1C98d2qUIg1DDzxF0iW46wSUsBaCCOac4YpzPYYcieKMh7vrPY3vydaceteye8ocR1V
         SnPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071048; x=1797675848;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Uw2unNQbBT+SZShLya8eIH4BLS8eg2LHzag08DVCBvU=;
        b=u+BTKxLu10rE1G4tkqcCvAyv2gAQWMuaCgBPKRwh/FnGFxLrOSC+1ApZvDnKL8dNa4
         rY1vqQ4JquDxPNGbtDvWjYWWiZLRxdXZSjbIo7GKTbImD5rRipbf1R8SXuNg/gGbsZ9y
         7GdqyYAvS5vG/v/5+LIptNGepz/Y99gJPXS4/vksbbsM8GQuYrtsWduD9TDDNFpN4mzO
         App9e2z68d0ekfNlhshj+bj/u2ItHQLWgrRJ3ESt/1V1ScgoTAbrfSASN+XVTBBlN3us
         +E1TM3aYqgYp1Gar06zj0vmX9VI8tq4ea8lDwuVWfrnRsux21/repFbWTxS3jSjjrmx9
         41qw==
X-Forwarded-Encrypted: i=1; AL+hErEoj5eICPcWTUAZlt8bOYcW51x/0PO1mO5LvfCSG8M5HVsZyPUuEBCZJEavPUY/q8EVmXrFfzE/v5wGA3Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ts9fZnJXA30XznONhA95BVecVvXl0Gt1IgRvr7vjeP6SRs559
	roO65ZCch3znHMTPu+gX5bDZnT3iGk/ChVrHVMWWfWk60NxdujPOqYFxhlOJY4nq/5c=
X-Gm-Gg: AZFdTZfn9csvOudiXNFpHvq9iyKWRdqXMfYcYhXhcGDjmVHT1fTrTw0lXsjBn0zVxeB
	UHHYf/RQlc9AT5DbyeN+lUAFuTREmpyX3vfMNgALG15G2WsgxvnTW2M4+1oDd3U5bobO4BJym8k
	gyFLz80eqBzql4oS237hVGqNb6s0U32nCoXloNz9oFxjYxKLXWNvH7sWyZ1nzOOJ6Lt41zg0uUf
	7wEjLc+r6VRzBY2QCwEusKezXBprYYW5ZyHaovJUhSDeA21y/xUJ94dblBBJfe88CenQtmcKKWN
	JEv7e/Tejd1jgLJIFsHMs98a8P9qAe2JzKcuCOFffAwrClmqN1n9dxvMm0neSsv4sowbGqblGAH
	ZEuD+0OVYK5jTSPkv95slo7XFrrkq9U4i7bPLbiF0Ok6VgpIdrNspJS6nRmH3aMnvgg1b97EYTU
	vcdvTdKJvgwq911E16Td6b0LcjpTfo/I9fVsd3tUd+9GX3wUksMC10ZTfYH+RnMfbBm/lVh022T
	DD/lfmaFnonhGM/JTtYLpG2idcfbAyXxzs5wBwlaQDwlcUIHOcyAMIwVj1sAmGI6ihCUTlxaCtf
	OPf2HJq8f8oml0mdrHPC
X-Received: by 2002:a05:600c:b8d:b0:4bc:30d2:eaba with SMTP id 5b1f17b1804b1-4bc36818386mr13326415e9.3.1797071047394;
        Sat, 12 Dec 2026 02:24:07 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79e417sm91855145e9.11.2026.12.12.02.24.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:24:06 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Subject: [PATCH v2 0/4] crypto: miscellaneous small fixes
Date: Sat, 12 Dec 2026 13:24:00 +0300
Message-Id: <20261212-crypto_trivial_v2-v2-0-5102e0810380@pereq.eu>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22MQQrCMBBFr1JmbcAMtKBXESmTdGpHJC2TNCild
 2+iW5fv8/7bILIKR7g2GyhniTKHAnhqwE8UHmxkKAx4xs6iReP1s6S5TypZ6NVnNO5imfxA7dg
 xlN+iPMr727zdfxxX92SfaqgajiIbpxT8VKc/ySLAvh/dhsLgngAAAA==
X-Change-ID: 20261212-crypto_trivial_v2-b91eacda5f6e
To: Lukas Wunner <lukas@wunner.de>, Ignat Korchagin <ignat@linux.win>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, 
 David Howells <dhowells@redhat.com>, Vivek Goyal <vgoyal@redhat.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-crypto@vger.kernel.org, keyrings@vger.kernel.org, 
 Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

These are some small bugs found by an audit at Pereq.  These bugs are
minor but obviously not intentional and the fixes are easy one liners.

I have tested these with live reproducers except the patch 3 where
just I changed "smaller > bigger" to "bigger > smaller" in the
warning output.

Changes in v2:
[PATCH 4/4] crypto: asymmetric_keys - Print the correct offset in a debug message
  Sashiko pointed out that we were still printing the wrong offset
  number and the other existing code in the file was too.  Both are
  fixed now.

Link to v1:
https://lore.kernel.org/r/20261204-crypto_trivial-v1-0-9e0865f6d9ff@pereq.eu

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
Dan Carpenter (4):
      crypto: rsassa-pkcs1 - Fix check for no hash prefix
      crypto: ccm - Fix off-by-one in set_msg_len()
      crypto: asymmetric_keys - Fix warning in pefile_strip_sig_wrapper()
      crypto: asymmetric_keys - Print the correct offsets in PKCS#7 messages

 crypto/asymmetric_keys/pkcs7_parser.c  | 4 ++--
 crypto/asymmetric_keys/verify_pefile.c | 2 +-
 crypto/ccm.c                           | 2 +-
 crypto/rsassa-pkcs1.c                  | 2 +-
 4 files changed, 5 insertions(+), 5 deletions(-)
---
base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
change-id: 20261212-crypto_trivial_v2-b91eacda5f6e

Best regards,
--  
Dan Carpenter <dan@pereq.eu>

