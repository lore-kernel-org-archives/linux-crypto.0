Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065006;
	b=cYHTgmS/uLGX2+dXEqMKTWafvL0xnIbTPw9zaqYar9hu8JK7TcKX+CR48AIDOMF3zRlA
	 etTw+XhRVepqnnpvmu2uP7Awp26qCOJi1F66kdf07/GVU5ZEUHR5G3a00D8ZprYl8jOeR
	 zWezH65H+LxdJw8D87SZRMeGiAj7fQkwtXeHSRZQvPPIUf7Xg2KqeoWIzOrRxwG5P0urc
	 CTIiv+620dbCFq2skklZSDFWXe++opgIxfG7aFfyIZQ3MQRXMtHZduZUQS85TfjRmURuR
	 fK3RoD1mLrQfqEkFRMjnpDpzXMW/M9YEm5v+R/B0CAtnBRRf+A0qv84DW2zG7YpS5xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065006;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=DV0GXZO+3FjWZLOP7y1IyK7DV2hFWs5sqONQ2B1bOL4=;
	b=h7hsivUgRxar2nOatDvE9b2QvV6Fv9IUDg5hdeqjbp0uk43UJ6uypyaC6K5PTCNolbrR
	 T0tK+eBWkAiSt5uHSxlnLn9Qm1NzPGkjTE4G7YQXB0bOFCAsRpn8uzHiKXzCaLpso5v61
	 3F0u84qm05VFKokfcSrEF2hJ1t3Eg4x+a6I/F6ZSMxKiYy76arZ3WNkgUJ0fJArNsyv93
	 y/jd8xz/zOwhR7nK+v2+SHPMy/ehFEIyqccUy8H2+V6U68IQdnGDnoZFjDs+6gxUjbZ7O
	 eiypC7QRxpGNT58LiAkNLAp0ODjRO3qmCaKZnzwExEvZmzeDNdw9iU3GsPPDg3EMZYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=wdcqUWRe;
	arc=none smtp.remote-ip=195.10.208.61
Received: from mout-b-201.mailbox.org (mout-b-201.mailbox.org [195.10.208.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCC31606A31A;
	Sat, 12 Dec 2026 08:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCC31606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=wdcqUWRe
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-201.mailbox.org (Postfix) with ESMTPS id 4jmg2B09ZxzLmHV;
	Sat, 12 Dec 2026 09:43:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797064994;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=DV0GXZO+3FjWZLOP7y1IyK7DV2hFWs5sqONQ2B1bOL4=;
	b=wdcqUWReBPa3qw0CEEzQIn2dayd8upcxciHF5hP6MG49AN3/69G44wzUbpb8rxMAoAKwAw
	PwAKqJfwYr7dL2ylUjq1GtTMRgTN5LdLuMpld9sqD3x0rlIX5RNKzLZ0iwgYlz3BG454cG
	thmiS8VEugzd9nOYpPSZSL0HR5HyTxCVKOGVxdt+++d25mu2kgt+t71TAgFyLrViduwEA1
	MvBnO3iVYSzNQenmf8GgocaEDyQlEtCXQ2i+vDY74Kg3EoxCdXwC63IMl4xg59T7IoYabw
	XuiL6aEp4V4NglwwYTrwxLKdWsmpUJ6uG3H3ZkkZn1XiesLdn2UO8ysSlduVSQ==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::202 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: linux-crypto@vger.kernel.org
Cc: Antoine Tenart <atenart@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Nikita Zhandarovich <n.zhandarovich@fintech.ru>,
	Antonio Quartulli <antonio@openvpn.net>,
	Christian Marangi <ansuelsmth@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH crypto v3 0/2] crypto: safexcel: fix AEAD DMA mapping and cleanup
Date: Sat, 12 Dec 2026 09:43:04 +0100
Message-ID: <cover.1797064549.git.ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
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
X-Rspamd-Queue-Id: 4jmg2B09ZxzLmHV

Hi,

This series fixes two DMA mapping bugs in the safexcel AEAD path. The
first avoids unmapping a destination list whose mapping failed. The
second maps each AEAD scatterlist entry with the direction its contents
need, which fixes silent output corruption on non-coherent systems.

In the v1 discussion, Herbert asked which caller is affected and whether
mapping the destination DMA_BIDIRECTIONAL would be enough. The caller is
in-tree ovpn: its in-place requests start with an 8-byte AAD entry that
shares a cache line with the payload. Mapping that entry
DMA_BIDIRECTIONAL, as the in-place path already does, is what corrupts
the output. The entry is bounced through SWIOTLB, and copying it back at
unmap dirties a stale cache line that the next unmap then writes over
the accelerator output. Patch 2 has the details.

v3 addresses the Sashiko review of v2. An out-of-place destination is
now mapped only from past its reserved AAD space, as a single
DMA_FROM_DEVICE mapping, and the per-entry directions are limited to
in-place requests on devices that need DMA syncs. The unmap blocks stay
duplicated, like other paths in the driver, to keep the fix small for
stable.

I tested this on a GL.iNet GL-MT6000 (MT7986 EIP97, non-coherent
Cortex-A53) with a matrix of AES-GCM requests in the ovpn in-place and
fragmented out-of-place layouts plus linear ones, for encryption and
decryption, at three data offsets and queue depths up to 400. The stock
driver failed 27 of the 72 cases, all ovpn layouts, and this series
fixes all of them. v3 also passed the same layouts with payloads from 1
to 4000 bytes.

Unfortunately no choice of direction can fix the case where two adjacent
device-written entries share a cache line and the first is small enough
to be bounced. While I have not seen this with ovpn or ESP, it might
explain the kTLS failure noted in v1 (still unfixed by this series).

Cheers!

Ralf Lici
Mandelbit Srl

---
Changes since v2 https://lore.kernel.org/linux-crypto/cover.1796286347.git.ralf@mandelbit.com/
- Rebase onto crypto-2.6.
- Leave the reserved AAD of an out-of-place destination unmapped and
  limit per-entry directions to in-place requests on devices that need
  DMA syncs. (Sashiko)

Changes since v1 https://lore.kernel.org/linux-crypto/cover.1789469436.git.ralf@mandelbit.com/
- Rebase onto crypto-2.6.
- Rewrite the commit message of patch 2 to explain why
  DMA_BIDIRECTIONAL is not safe for small entries and to name the
  in-tree caller. (Herbert)


Ralf Lici (2):
  crypto: safexcel - Avoid unmapping failed DMA mappings
  crypto: safexcel - Map AEAD buffers with accurate DMA directions

 .../crypto/inside-secure/safexcel_cipher.c    | 165 ++++++++++++++++--
 1 file changed, 146 insertions(+), 19 deletions(-)


base-commit: 703737c39ee5d84dd9ba67d3f617bed948be2d1f
-- 
2.56.1

