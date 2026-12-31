Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798707691;
	b=IFb9iJVPK7u1qDmHrzElYJ3FHhG53vyvVhn2ixWDyrz9A+V2Mq+kSLixnKkVUUZNSNJC
	 oexs6lVOw/9syhoYx/0gFhF37gIA2OO8RTEI1SExA4h3kUR2q4xYNGF92YWw0TPCo7Lwb
	 dcVbnWy+dXlP6NTTAo3IYl0WKyKn4asShPyRz5rlDjx2L8LQUdhiGqanTISMqSZVuNAy1
	 9dpeiIPjSyG1dTlY1AOWcfajfR0Ov40Cb2fxWbQMxgrNDBP2FUsotn9TnC90jxgPOUdTI
	 pyq/UD37vuixhb12zy3jVmHBlyOmilpQHClIlJ42FYQAPUHsXq96m0aBIShpQaO9abA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798707691;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=LSQ/pNjqbtGYh1XCV0Ff/K8rLigJQsCQxPJbfRY/DNk=;
	b=sVBOj8akqHCARBPZeXKTQOA791wbdWXGhlnegMjXANFD2cacnfW+2BPplQ1BHprarheX
	 daxNc4aJoLX7MXoT2yOFRm8JJvgLYVJSin3WkYd2IZhcag52qQYLsnH3mq9QVDdzNlKBC
	 0lbLOWhyr6c8/oXqNuNy82t1vFW13haOZxVo5jr83kk7qN3SjSp5WFFtDT7sDv4CrHtxb
	 1tEhgKOaZ9ZbwbA8NvMNp0gNEL0Y2aZP+paIVozdlk01OaopsqdDIg8bGABrmk4jxPnM6
	 0YqcEQmjKFYpN1oVFj4FQqwMQwpUG00hM5f8fY6npyekCRk7T/ubJ2FzeM8/dQIm0jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.65
Received: from mail-oa2-f1.google.com (mail-oa2-f1.google.com [74.125.231.65])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6188D606A683
	for <linux-crypto@vger.kernel.org>; Thu, 31 Dec 2026 09:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6188D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oa2-f1.google.com with SMTP id 586e51a60fabf-523a019c58fso523949fac.0
        for <linux-crypto@vger.kernel.org>; Thu, 31 Dec 2026 01:01:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798707690; x=1799312490;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LSQ/pNjqbtGYh1XCV0Ff/K8rLigJQsCQxPJbfRY/DNk=;
        b=olXneF7xNqv0/Doq7OcJ5cu0jJz0Z8eed/C4Xa8eOQI2CHdvRttL1OHb96Xet7+mTq
         r/zYZ29WFUynbi6HzBciudBzHt2+9RWYXmVRU4mcINlr+KXqjS6jQKW18Gbux+yUBDwe
         9ERgMGETA961vLSU46gyy6oRU/Q+R8CUm3ytXCpNW9yM7HOUjf0V3CknIuBNIgfyhr4h
         ESqmr7x8okjsFr8HJE72/qkZXAGLwWcNxRCLcO6Vngm4gefy7fRGuDl9YEDD1/Nf15IX
         Z+dqmp+spTAFga6uxbuZp2EszW3SLoivb1keEv17Rm6j0CywFNKjx87Q/kYybvu1HVBP
         +wQw==
X-Forwarded-Encrypted: i=1; AL+hErG51uI7jCuObHHy9POWAq/yo5vofttoU8+29pglYvk2DGD17p85ut12i8wzm9WOKS2HFFr4o8dElxH2jsw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCS2qkOfBDK+deowVnpdDKrQJ/0zTWtQh0A2bzqpXVlTO7kH6H
	/jD/m/QUkln3+J811EqZqKpF/TgGUBJhoaolIzVB3Vz9kWTcsMt+K5JQ9ecs1+hoj7mqSqHrcaQ
	XN5J8PDtIohuloi9mVfcHXRyHILJcF1Eo+B6fcj4FQuEmw7yGKxB8C8loOqY=
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:660c:b0:599:db03:f533 with SMTP id
 5614622812f47-599db03f820mr253591b6e.15.1798707690444; Thu, 31 Dec 2026
 01:01:30 -0800 (PST)
Date: Thu, 31 Dec 2026 01:01:30 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b3619ea.2d87765f.1a89df.0022.GAE@google.com>
Subject: [syzbot] [mm?] KMSAN: uninit-value in sw842_decompress (3)
From: syzbot <syzbot+c57728cc946747c9f5fd@syzkaller.appspotmail.com>
To: davem@davemloft.net, haren@us.ibm.com, herbert@gondor.apana.org.au, 
	linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    a79543c10b20 Merge tag 'gfs2-for-7.5' of git://git.kernel...
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=140f51ff980000
kernel config:  https://syzkaller.appspot.com/x/.config?x=460eede322bee63d
dashboard link: https://syzkaller.appspot.com/bug?extid=c57728cc946747c9f5fd
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/dc93d7dc8743/disk-a79543c1.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/e63cc7dc2670/vmlinux-a79543c1.xz
kernel image: https://storage.googleapis.com/syzbot-assets/28639e7c025c/bzImage-a79543c1.xz

AI-generated root cause summary:
KMSAN reports an uninitialized-value read in `sw842_decompress()`
(`lib/842/842_decompress.c:306`) on the 5-bit opcode `op` loaded by
`next_bits(&p, &op, OP_BITS)` at line 300, whose origin points directly to
`alloc_zpdesc()` (`mm/zsmalloc.c:299`) inside `zs_store() -> alloc_zspage()`
with no intermediate `__msan_memcpy` origin chain. Static audit ruled out the
obvious hypotheses: `mm/zsmalloc.c` is KMSAN-instrumented (not excluded in
`mm/Makefile`), `obj_write()` and `zs_obj_read_sg_begin()` use matching offset
and `ZsHugePage()` calculations, `zs_store()` holds `zspage_read_lock()` across
`obj_write()` on reused zspages (and new zspages are not yet published or
movable), `__zs_compact()` and `zs_page_migrate()` hold
`zspage_write_trylock()`, `zswap_store_page()` handle/xarray lifecycle is
consistent, and `lib/842/842_decompress.c` bit-reader helpers properly bound
reads against `p->ilen`. Because the verified code paths appear sound, the exact
trigger that left the byte read by `next_bits()` with the original untouched
`alloc_zpdesc()` KMSAN poison/origin remains inconclusive (potentially an
elusive race, state corruption, or KMSAN metadata-propagation edge case not
captured in the report).

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=c57728cc946747c9f5fd

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+c57728cc946747c9f5fd@syzkaller.appspotmail.com

=====================================================
BUG: KMSAN: uninit-value in sw842_decompress+0x78f/0x1860 lib/842/842_decompress.c:306
 sw842_decompress+0x78f/0x1860 lib/842/842_decompress.c:306
 crypto842_sdecompress+0x46/0x60 crypto/842.c:53
 scomp_acomp_comp_decomp+0xaf2/0x11b0 include/crypto/internal/scompress.h:-1
 scomp_acomp_decompress+0x30/0x40 crypto/scompress.c:286
 crypto_acomp_decompress+0x598/0xe10 crypto/acompress.c:297
 __zswap_decompress+0x388/0x910 mm/zswap.c:996
 zswap_decompress+0x336/0x470 mm/zswap.c:1034
 zswap_load+0x1b3/0x6c0 mm/zswap.c:1771
 swap_read_folio+0x9d5/0x13d0 mm/page_io.c:513
 swapin_sync+0x1b1/0x210 mm/swap_state.c:768
 do_swap_page+0x13e7/0x8a70 mm/memory.c:5118
 handle_pte_fault mm/memory.c:6775 [inline]
 __handle_mm_fault mm/memory.c:6924 [inline]
 handle_mm_fault+0x3256/0x7760 mm/memory.c:7091
 do_user_addr_fault+0x181f/0x2610 arch/x86/mm/fault.c:1343
 handle_page_fault arch/x86/mm/fault.c:1483 [inline]
 exc_page_fault+0x70/0xb0 arch/x86/mm/fault.c:1536
 asm_exc_page_fault+0x2b/0x30 arch/x86/include/asm/idtentry.h:595

Uninit was stored to memory at:
 next_bits+0xabe/0xd90 lib/842/842_decompress.c:118
 sw842_decompress+0x1bc/0x1860 lib/842/842_decompress.c:300
 crypto842_sdecompress+0x46/0x60 crypto/842.c:53
 scomp_acomp_comp_decomp+0xaf2/0x11b0 include/crypto/internal/scompress.h:-1
 scomp_acomp_decompress+0x30/0x40 crypto/scompress.c:286
 crypto_acomp_decompress+0x598/0xe10 crypto/acompress.c:297
 __zswap_decompress+0x388/0x910 mm/zswap.c:996
 zswap_decompress+0x336/0x470 mm/zswap.c:1034
 zswap_load+0x1b3/0x6c0 mm/zswap.c:1771
 swap_read_folio+0x9d5/0x13d0 mm/page_io.c:513
 swapin_sync+0x1b1/0x210 mm/swap_state.c:768
 do_swap_page+0x13e7/0x8a70 mm/memory.c:5118
 handle_pte_fault mm/memory.c:6775 [inline]
 __handle_mm_fault mm/memory.c:6924 [inline]
 handle_mm_fault+0x3256/0x7760 mm/memory.c:7091
 do_user_addr_fault+0x181f/0x2610 arch/x86/mm/fault.c:1343
 handle_page_fault arch/x86/mm/fault.c:1483 [inline]
 exc_page_fault+0x70/0xb0 arch/x86/mm/fault.c:1536
 asm_exc_page_fault+0x2b/0x30 arch/x86/include/asm/idtentry.h:595

Uninit was created at:
 __alloc_frozen_pages_noprof+0x801/0x1160 mm/page_alloc.c:5606
 __alloc_pages_noprof mm/page_alloc.c:5617 [inline]
 alloc_pages_node_noprof+0x96/0x190 mm/page_alloc.c:5631
 alloc_zpdesc mm/zsmalloc.c:299 [inline]
 alloc_zspage+0x28e/0x1820 mm/zsmalloc.c:1048
 zs_store+0x8ba/0x1fc0 mm/zsmalloc.c:1341
 zswap_compress mm/zswap.c:950 [inline]
 zswap_store_page mm/zswap.c:1550 [inline]
 zswap_store+0x2888/0x4340 mm/zswap.c:1663
 swap_writeout+0x720/0x1230 mm/page_io.c:249
 pageout mm/vmscan.c:619 [inline]
 shrink_folio_list+0x7264/0x9bd0 mm/vmscan.c:1857
 evict_folios mm/vmscan.c:5451 [inline]
 evict_folio_lists+0x47d4/0x6ef0 mm/vmscan.c:5630
 try_to_shrink_lruvec+0x14b6/0x4000 mm/vmscan.c:5685
 shrink_one+0x545/0xc40 mm/vmscan.c:5750
 shrink_many mm/vmscan.c:5816 [inline]
 lru_gen_shrink_node mm/vmscan.c:5903 [inline]
 shrink_node+0xa246/0xb2e0 mm/vmscan.c:6928
 kswapd_shrink_node mm/vmscan.c:7720 [inline]
 balance_pgdat mm/vmscan.c:7891 [inline]
 kswapd+0x4f2b/0x7800 mm/vmscan.c:8166
 kthread+0x54b/0x600 kernel/kthread.c:436
 ret_from_fork+0x202/0x8c0 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

CPU: 0 UID: 0 PID: 5240 Comm: dhcpcd Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
=====================================================


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
